<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Fortify\TwoFactorAuthenticatable;
use Laravel\Jetstream\HasProfilePhoto;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens;

    /** @use HasFactory<\Database\Factories\UserFactory> */
    use HasFactory;

    use HasProfilePhoto;
    use Notifiable;
    use TwoFactorAuthenticatable;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'role',
        'level',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
        'two_factor_recovery_codes',
        'two_factor_secret',

    ];

    /**
     * The accessors to append to the model's array form.
     *
     * @var array<int, string>
     */
    protected $appends = [
        'profile_photo_url',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    public function isKaprodiOrSetara(): bool
    {
        return in_array(strtolower($this->role ?? ''), ['kaprodi', 'dekan', 'sekprodi']);
    }

    public function isKaprodi(): bool
    {
        return in_array(strtolower($this->role ?? ''), ['kaprodi', 'dekan', 'sekprodi']);
    }

    public function isStrictKaprodi(): bool
    {
        $role = strtolower(trim($this->role ?? ''));
        if ($role === 'sekprodi') {
            return false;
        }

        if ($role === 'kaprodi') {
            return true;
        }

        $jabatan = strtolower($this->profil?->jabatan_struktural ?? $this->dosenProfil?->jabatan_struktural ?? '');

        if (str_contains($jabatan, 'sekprodi') || str_contains($jabatan, 'sekretaris')) {
            return false;
        }

        return str_contains($jabatan, 'kaprodi') || str_contains($jabatan, 'ketua prodi');
    }

    public function isSekprodi(): bool
    {
        if (strtolower(trim($this->role ?? '')) === 'sekprodi') {
            return true;
        }

        $jabatan = strtolower($this->profil?->jabatan_struktural ?? $this->dosenProfil?->jabatan_struktural ?? '');

        return str_contains($jabatan, 'sekprodi') || str_contains($jabatan, 'sekretaris');
    }

    public function isDekan(): bool
    {
        if (strtolower($this->role ?? '') === 'dekan') {
            return true;
        }

        $jabatan = strtolower($this->profil?->jabatan_struktural ?? $this->dosenProfil?->jabatan_struktural ?? '');

        return str_contains($jabatan, 'dekan');
    }

    public function canEditOrDeleteRps(?\App\Models\Rps $rps = null): bool
    {
        if ((int) $this->level === 1) {
            return true;
        }

        if (! $rps) {
            return $this->isKaprodiOrSetara();
        }

        $userProdiName = $this->profil?->prodi ?? $this->dosenProfil?->prodi;
        if ($userProdiName && $rps->prodi) {
            $userProdi = \App\Models\Prodi::where('nama_prodi', $userProdiName)
                ->orWhere('kode_prodi', $userProdiName)
                ->first();

            if ($userProdi && $rps->prodi_id && (int) $userProdi->id !== (int) $rps->prodi_id) {
                return false;
            }

            if (strtolower(trim($userProdiName)) !== strtolower(trim($rps->prodi->nama_prodi))
                && strtolower(trim($userProdiName)) !== strtolower(trim($rps->prodi->kode_prodi ?? ''))) {
                return false;
            }
        }

        if ($this->isKaprodiOrSetara()) {
            return true;
        }

        if ((int) $rps->koordinator_id === (int) $this->id) {
            return true;
        }

        if ($rps->pengampu()->where('users.id', $this->id)->exists()) {
            return true;
        }

        return false;
    }

    /**
     * Relasi One-to-One ke DosenProfil
     */
    public function profil(): \Illuminate\Database\Eloquent\Relations\HasOne
    {
        return $this->hasOne(DosenProfil::class, 'user_id');
    }

    public function dosenProfil()
    {
        return $this->hasOne(DosenProfil::class, 'user_id');
    }

    /**
     * Scope query dosen yang valid (bukan dosen dummy/otomatis dengan format NIK/NIDN DOSEN_xxx)
     */
    public function scopeValidDosen($query)
    {
        return $query->whereHas('profil', function ($q) {
            $q->where(function ($sq) {
                $sq->whereNull('nik')
                    ->orWhere(function ($ssq) {
                        $ssq->where('nik', 'not like', 'DOSEN_%')
                            ->where('nik', 'not like', 'dosen_%');
                    });
            })->where(function ($sq) {
                $sq->whereNull('nidn')
                    ->orWhere(function ($ssq) {
                        $ssq->where('nidn', 'not like', 'DOSEN_%')
                            ->where('nidn', 'not like', 'dosen_%');
                    });
            });
        });
    }
}
