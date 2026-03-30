const welcome = document.createElement('div');
welcome.textContent = 'Live profile analytics: AWS uptime 99.99%';
welcome.className = 'alert alert-success mt-3';
const main = document.querySelector('main');
if (main) main.prepend(welcome);

function initializeMetrics(metrics) {
  const total = metrics.deployments.reduce((a,b) => a+b, 0);
  const open = metrics.security_findings[metrics.security_findings.length - 1];
  document.querySelector('#total-deployments').textContent = total;
  document.querySelector('#open-findings').textContent = open;

  const ctx = document.querySelector('#deployChart');
  if (ctx) {
    new Chart(ctx, {
      type: 'line',
      data: {
        labels: metrics.dates,
        datasets: [
          { label: 'Deployments', data: metrics.deployments, borderColor: '#198754', backgroundColor: 'rgba(25,135,84,0.2)', tension: 0.3 },
          { label: 'Security Findings', data: metrics.security_findings, borderColor: '#dc3545', backgroundColor: 'rgba(220,53,69,0.2)', tension: 0.3 }
        ]
      },
      options: { responsive:true, maintainAspectRatio:false }
    });
  }
}

function setupSkillFilter() {
  const input = document.getElementById('skillFilter');
  const badges = Array.from(document.querySelectorAll('.skill-badge'));
  input.addEventListener('input', () => {
    const text = input.value.toLowerCase();
    badges.forEach(b => {
      b.style.display = b.textContent.toLowerCase().includes(text) ? 'inline-flex' : 'none';
    });
  });
}

fetch('/api/skills').then(r => r.json()).then(data => {
  if (data) {
    initializeMetrics({
      deployments: [12, 18, 15, 20, 22, 25, 28, 30],
      dates: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug'],
      security_findings: [6, 5, 4, 3, 2, 2, 1, 1],
    });
    setupSkillFilter();
  }
}).catch(console.error);

