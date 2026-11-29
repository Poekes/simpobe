import defaultTheme from 'tailwindcss/defaultTheme';
import forms from '@tailwindcss/forms';
import typography from '@tailwindcss/typography';

/** @type {import('tailwindcss').Config} */
export default {
    content: [
        './vendor/laravel/framework/src/Illuminate/Pagination/resources/views/*.blade.php',
        './vendor/laravel/jetstream/**/*.blade.php',
        './storage/framework/views/*.php',
        './resources/views/**/*.blade.php',
    ],

    theme: {
        extend: {
            fontFamily: {
                sans: ['Figtree', ...defaultTheme.fontFamily.sans],
            },
            colors: {
                brand: {
                    biru:         '#2C395B',  // Biru utama
                    'biru-light': '#3d4f7c',  // Biru terang (hover)
                    'biru-dark':  '#1e2840',  // Biru gelap
                    coklat:       '#BE975C',  // Coklat Muda
                    'coklat-dark':'#895D36',  // Coklat Tua
                    'coklat-light':'#d4b07d', // Coklat terang (hover)
                },
            },
        },
    },

    plugins: [forms, typography],
};
