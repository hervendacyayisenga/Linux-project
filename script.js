// System Data
const systemData = {
    overview: {
        server: "AWS EC2 Instance",
        os: "Ubuntu 22.04 LTS",
        instanceId: "i-0a2b3c4d5e6f7g8h9",
        region: "us-east-1",
        ip: "10.0.0.1",
        ram: "1GB (t2.micro)",
        disk: "8GB SSD"
    },
    users: [
        { id: "frontend1", name: "Alice Developer", role: "Frontend Dev", gid: 1004, uid: 1004, shell: "/bin/bash", home: "/home/frontend1" },
        { id: "frontend2", name: "Bob Designer", role: "Frontend Dev", gid: 1004, uid: 1005, shell: "/bin/bash", home: "/home/frontend2" },
        { id: "frontend3", name: "Charlie Coder", role: "Frontend Dev", gid: 1004, uid: 1006, shell: "/bin/bash", home: "/home/frontend3" }
    ],
    groups: [
        { name: "frontend-dev", gid: 1004, purpose: "Frontend team workspace" },
        { name: "dev-all", gid: 1005, purpose: "General development access" }
    ],
    directories: [
        { path: "/opt/techstart/projects/frontend/", owner: "root", group: "frontend-dev", perm: "2775", sgid: "Active" }
    ],
    commands: [
        { category: "User Creation", cmd: "sudo useradd -m -s /bin/bash -c \"Alice Developer\" -G dev-all frontend1" },
        { category: "Permissions", cmd: "sudo chown -R root:frontend-dev /opt/techstart/projects/frontend/" },
        { category: "SGID", cmd: "sudo chmod 2775 /opt/techstart/projects/frontend/" }
    ]
};

// UI Components
const Components = {
    overview: () => `
        <div class="grid">
            <div class="card">
                <div class="card-title">Instance Type</div>
                <div class="card-value">${systemData.overview.ram}</div>
            </div>
            <div class="card">
                <div class="card-title">Operating System</div>
                <div class="card-value">${systemData.overview.os}</div>
            </div>
            <div class="card">
                <div class="card-title">Public IP</div>
                <div class="card-value">${systemData.overview.ip}</div>
            </div>
            <div class="card">
                <div class="card-title">Region</div>
                <div class="card-value">${systemData.overview.region}</div>
            </div>
        </div>
        <div class="card" style="margin-top: 2rem;">
            <div class="card-title">Instance ID</div>
            <div class="card-value" style="font-size: 1.2rem;">${systemData.overview.instanceId}</div>
        </div>
    `,
    users: () => `
        <div class="card">
            <div class="card-title">Frontend Team Accounts</div>
            <table style="width: 100%; border-collapse: collapse; margin-top: 1rem;">
                <thead>
                    <tr style="text-align: left; border-bottom: 1px solid var(--border);">
                        <th style="padding: 1rem;">Username</th>
                        <th style="padding: 1rem;">Full Name</th>
                        <th style="padding: 1rem;">UID/GID</th>
                        <th style="padding: 1rem;">Home</th>
                    </tr>
                </thead>
                <tbody>
                    ${systemData.users.map(u => `
                        <tr style="border-bottom: 1px solid var(--border);">
                            <td style="padding: 1rem; color: var(--primary); font-weight: 600;">${u.id}</td>
                            <td style="padding: 1rem;">${u.name}</td>
                            <td style="padding: 1rem;">${u.uid} / ${u.gid}</td>
                            <td style="padding: 1rem; font-family: monospace; font-size: 0.8rem;">${u.home}</td>
                        </tr>
                    `).join('')}
                </tbody>
            </table>
        </div>
    `,
    directories: () => `
        <div class="grid" style="grid-template-columns: 1fr 1.5fr;">
            <div class="card">
                <div class="card-title">Folder Hierarchy</div>
                <ul class="tree" style="margin-top: 1rem;">
                    <li>/opt/techstart
                        <ul>
                            <li>projects
                                <ul>
                                    <li style="color: var(--primary); font-weight: 600;">frontend/ (2775)</li>
                                    <li>backend/</li>
                                    <li>infrastructure/</li>
                                </ul>
                            </li>
                            <li>shared/
                                <ul>
                                    <li>docs/</li>
                                    <li>resources/</li>
                                </ul>
                            </li>
                            <li>logs/</li>
                        </ul>
                    </li>
                </ul>
            </div>
            <div class="card">
                <div class="card-title">Active Permissions (Frontend)</div>
                <div style="margin-top: 1rem;">
                    <div style="padding: 1rem; background: rgba(56, 189, 248, 0.1); border-radius: 12px; margin-bottom: 1rem;">
                        <span style="display: block; font-size: 0.8rem; color: var(--text-muted);">Current Workspace</span>
                        <span style="font-size: 1.1rem; font-weight: 600;">/opt/techstart/projects/frontend/</span>
                    </div>
                    <div style="display: flex; flex-direction: column; gap: 0.8rem;">
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.5rem 0; border-bottom: 1px solid var(--border);">
                            <span>Owner</span>
                            <span style="color: var(--text-main);">root</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.5rem 0; border-bottom: 1px solid var(--border);">
                            <span>Group</span>
                            <span style="color: var(--primary); font-weight: 600;">frontend-dev</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.5rem 0; border-bottom: 1px solid var(--border);">
                            <span>Mode</span>
                            <span style="color: var(--accent); font-weight: 700;">2775 (SGID Set)</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    `,
    sudo: () => `
        <div class="card">
            <div class="card-title">Security Policies (Frontend)</div>
            <div style="margin-top: 1.5rem; display: flex; flex-direction: column; gap: 1.5rem;">
                <div class="status-indicator" style="background: rgba(248, 113, 113, 0.1); color: #f87171; border: 1px solid rgba(248, 113, 113, 0.2);">
                    <span class="pulse" style="background: #f87171; box-shadow: 0 0 10px #f87171;"></span>
                    Access Level: RESTRICTED (No Sudo)
                </div>
                <div class="info-box" style="background: rgba(56, 189, 248, 0.05); padding: 1rem; border-radius: 12px; border-left: 4px solid var(--primary);">
                    <p style="color: var(--text-main); font-size: 0.95rem; line-height: 1.6;">
                        <strong>Frontend Developers</strong> (frontend1, frontend2, frontend3) are not granted sudo privileges. This follows the <em>Principle of Least Privilege</em> (PoLP).
                    </p>
                </div>
                <div class="grid" style="grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="card" style="padding: 1rem;">
                        <div class="card-title" style="font-size: 0.7rem;">Password Policy</div>
                        <ul style="list-style: none; margin-top: 0.5rem; font-size: 0.85rem; color: var(--text-muted);">
                            <li>• Max Age: <span style="color: var(--text-main);">90 Days</span></li>
                            <li>• Min Age: <span style="color: var(--text-main);">7 Days</span></li>
                            <li>• Warning: <span style="color: var(--text-main);">14 Days</span></li>
                        </ul>
                    </div>
                    <div class="card" style="padding: 1rem;">
                        <div class="card-title" style="font-size: 0.7rem;">Authentication</div>
                        <ul style="list-style: none; margin-top: 0.5rem; font-size: 0.85rem; color: var(--text-muted);">
                            <li>• Shell: <span style="color: var(--text-main);">/bin/bash</span></li>
                            <li>• SSH Access: <span style="color: var(--accent);">Enabled</span></li>
                            <li>• Forced Change: <span style="color: var(--primary);">Yes (1st Login)</span></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    `,
    terminal: () => `
        <div class="card" style="background: #000; font-family: monospace;">
            <div style="color: #666; margin-bottom: 1rem;">// TechStart Infrastructure-as-Code History</div>
            ${systemData.commands.map(c => `
                <div style="margin-bottom: 1rem;">
                    <div style="color: var(--secondary); font-size: 0.8rem;"># ${c.category}</div>
                    <div style="color: var(--text-main); font-size: 0.9rem;">$ ${c.cmd}</div>
                </div>
            `).join('')}
            <div style="color: var(--primary);">$ <span class="blink">_</span></div>
        </div>
    `
};

// Tab Controller
const tabContent = document.getElementById('tab-content');
const pageTitle = document.getElementById('page-title');
const navItems = document.querySelectorAll('.nav-item');

function switchTab(tabId) {
    // Update active state
    navItems.forEach(item => item.classList.remove('active'));
    document.querySelector(`[data-tab="${tabId}"]`).classList.add('active');

    // Update Title
    pageTitle.textContent = tabId.charAt(0).toUpperCase() + tabId.slice(1) + (tabId === 'overview' ? ' Dashboard' : ' Management');

    // Render Component
    tabContent.style.opacity = '0';
    setTimeout(() => {
        tabContent.innerHTML = Components[tabId]();
        tabContent.style.opacity = '1';
    }, 200);
}

// Initial Load
setTimeout(() => {
    switchTab('overview');
}, 500);

// Event Listeners
navItems.forEach(item => {
    item.addEventListener('click', (e) => {
        e.preventDefault();
        const tabId = item.getAttribute('data-tab');
        switchTab(tabId);
    });
});

// Animation helper
tabContent.style.transition = 'opacity 0.3s ease';
