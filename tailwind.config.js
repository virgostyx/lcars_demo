// tailwind.config.js
const lcarsExtensions = require("./config/tailwind.lcars.js")

module.exports = {
    content: [
        "./public/*.html",
        "./app/helpers/**/*.rb",
        "./app/javascript/**/*.js",
        "./app/views/**/*.{erb,haml,html,slim}",
        "./app/components/**/*.{rb,erb,html}",      // ← Include components!
        "./spec/components/previews/**/*.rb",        // ← Include previews!
    ],

    theme: {
        extend: {
            ...lcarsExtensions,
        },
    },

    plugins: [
        require("@tailwindcss/forms")({
            strategy: "class",   // Only apply form styles when class is explicitly added
        }),
        require("@tailwindcss/typography"),
    ],
}