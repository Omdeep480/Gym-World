/**
 * GymPro Management System — Main JavaScript
 */

// ── Auto-hide alert messages after 4 seconds ─────────────────────────────
document.addEventListener('DOMContentLoaded', function () {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity 0.5s ease';
            alert.style.opacity   = '0';
            setTimeout(function () { alert.remove(); }, 500);
        }, 4000);
    });

    // ── Auto-calculate membership end date based on plan selection ────────
    const planSelect  = document.querySelector('select[name="planId"]');
    const joinInput   = document.querySelector('input[name="joinDate"]');
    const endInput    = document.querySelector('input[name="membershipEndDate"]');

    if (planSelect && joinInput && endInput) {
        function recalcEndDate() {
            const selectedOption = planSelect.options[planSelect.selectedIndex];
            const text = selectedOption ? selectedOption.text : '';
            // Extract "X mo." from option text like "Basic Monthly — ₹999 / 1 mo."
            const match = text.match(/(\d+)\s*mo/);
            const joinVal = joinInput.value;

            if (match && joinVal) {
                const months  = parseInt(match[1]);
                const start   = new Date(joinVal);
                start.setMonth(start.getMonth() + months);
                // Format as YYYY-MM-DD
                const yyyy = start.getFullYear();
                const mm   = String(start.getMonth() + 1).padStart(2, '0');
                const dd   = String(start.getDate()).padStart(2, '0');
                endInput.value = `${yyyy}-${mm}-${dd}`;
            }
        }

        planSelect.addEventListener('change', recalcEndDate);
        joinInput.addEventListener('change', recalcEndDate);
    }

    // ── Set today's date as default for date inputs ───────────────────────
    const today = new Date().toISOString().split('T')[0];
    const paymentDateInput = document.querySelector('input[name="paymentDate"]');
    if (paymentDateInput && !paymentDateInput.value) {
        paymentDateInput.value = today;
    }
    if (joinInput && !joinInput.value) {
        joinInput.value = today;
    }

    // ── Confirm delete dialogs ─────────────────────────────────────────────
    document.querySelectorAll('[data-confirm]').forEach(function (el) {
        el.addEventListener('click', function (e) {
            if (!confirm(el.dataset.confirm)) {
                e.preventDefault();
            }
        });
    });

    // ── Table row click to highlight ──────────────────────────────────────
    document.querySelectorAll('tbody tr').forEach(function (row) {
        row.style.cursor = 'default';
    });

    // ── Sidebar active link highlight ─────────────────────────────────────
    // (handled server-side via currentPage attribute, but this ensures JS fallback)
    const currentPath = window.location.pathname;
    document.querySelectorAll('.nav-item').forEach(function (link) {
        const href = link.getAttribute('href');
        if (href && currentPath.includes(href.split('?')[0].split('/').pop())) {
            link.classList.add('active');
        }
    });
});
