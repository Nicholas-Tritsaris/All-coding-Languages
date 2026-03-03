// Clock
function updateClock() {
    const now = new Date();
    const timeString = now.toLocaleTimeString('en-US', { 
        hour12: false,
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit'
    });
    document.getElementById('clock').textContent = timeString;
}
setInterval(updateClock, 1000);
updateClock();

// Filter functionality
const filterBtns = document.querySelectorAll('.filter-btn');
const langCards = document.querySelectorAll('.lang-card');

filterBtns.forEach(btn => {
    btn.addEventListener('click', () => {
        // Update active button
        filterBtns.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        
        const filter = btn.dataset.filter;
        
        // Filter cards with animation
        langCards.forEach(card => {
            const categories = card.dataset.category.split(' ');
            
            if (filter === 'all' || categories.includes(filter)) {
                card.style.display = 'block';
                setTimeout(() => {
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, 10);
            } else {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    card.style.display = 'none';
                }, 300);
            }
        });
    });
});

// Add hover sound effect (optional - requires audio file)
// const hoverSound = new Audio('path/to/hover.mp3');
// langCards.forEach(card => {
//     card.addEventListener('mouseenter', () => {
//         hoverSound.currentTime = 0;
//         hoverSound.play();
//     });
// });

// Random glitch effect on cards
setInterval(() => {
    const randomCard = langCards[Math.floor(Math.random() * langCards.length)];
    randomCard.style.transform = 'translateX(2px)';
    setTimeout(() => {
        randomCard.style.transform = 'translateX(-2px)';
        setTimeout(() => {
            randomCard.style.transform = 'translateX(0)';
        }, 50);
    }, 50);
}, 5000);

// Parallax effect for hero
document.addEventListener('mousemove', (e) => {
    const hero = document.querySelector('.hero');
    const x = (window.innerWidth - e.pageX * 2) / 100;
    const y = (window.innerHeight - e.pageY * 2) / 100;
    
    hero.style.backgroundPosition = `${x}px ${y}px`;
});

// Theme Toggle
const themeToggle = document.getElementById('themeToggle');

function initializeTheme() {
    const savedTheme = localStorage.getItem('theme') || 'default';
    
    if (savedTheme === 'cyberpunk') {
        document.body.classList.add('theme-cyberpunk');
        themeToggle.textContent = '◈ DEFAULT';
    } else {
        document.body.classList.remove('theme-cyberpunk');
        themeToggle.textContent = '◈ CYBERPUNK';
    }
}

themeToggle.addEventListener('click', () => {
    const currentTheme = localStorage.getItem('theme') || 'default';
    
    if (currentTheme === 'cyberpunk') {
        localStorage.setItem('theme', 'default');
        document.body.classList.remove('theme-cyberpunk');
        themeToggle.textContent = '◈ CYBERPUNK';
    } else {
        localStorage.setItem('theme', 'cyberpunk');
        document.body.classList.add('theme-cyberpunk');
        themeToggle.textContent = '◈ DEFAULT';
    }
});

// Initialize theme on page load
initializeTheme();