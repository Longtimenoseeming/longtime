<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TimezoneClockPage.aspx.cs" Inherits="TimezoneClockPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Multi-Timezone Digital Clock</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Arial', sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            max-width: 1200px;
            width: 100%;
        }
        
        .clock-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .clock-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.3);
        }
        
        .timezone-name {
            font-size: 24px;
            color: #fff;
            margin-bottom: 15px;
            font-weight: bold;
        }
        
        .timezone-offset {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.7);
            margin-bottom: 15px;
        }
        
        .digital-clock {
            font-size: 48px;
            font-weight: bold;
            color: #00ff88;
            font-family: 'Courier New', monospace;
            letter-spacing: 2px;
            text-shadow: 0 0 10px rgba(0, 255, 136, 0.5);
            margin: 20px 0;
            min-height: 60px;
        }
        
        .clock-date {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.8);
            margin-top: 15px;
        }
        
        .header {
            text-align: center;
            color: white;
            margin-bottom: 40px;
            width: 100%;
        }
        
        .header h1 {
            font-size: 36px;
            margin-bottom: 10px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
        }
        
        .header p {
            font-size: 16px;
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <div style="width: 100%;">
        <div class="header">
            <h1>🕐 Multi-Timezone Digital Clock</h1>
            <p>Real-time clocks across different time zones</p>
        </div>
        
        <div class="container" id="clockContainer">
            <!-- Clocks will be generated here by JavaScript -->
        </div>
    </div>

    <script>
        // Define timezones to display
        const timezones = [
            { name: 'New York', offset: 'America/New_York' },
            { name: 'London', offset: 'Europe/London' },
            { name: 'Tokyo', offset: 'Asia/Tokyo' },
            { name: 'Sydney', offset: 'Australia/Sydney' },
            { name: 'Dubai', offset: 'Asia/Dubai' },
            { name: 'Singapore', offset: 'Asia/Singapore' },
            { name: 'Hong Kong', offset: 'Asia/Hong_Kong' },
            { name: 'Shanghai', offset: 'Asia/Shanghai' },
            { name: 'Delhi', offset: 'Asia/Kolkata' },
            { name: 'São Paulo', offset: 'America/Sao_Paulo' },
            { name: 'Los Angeles', offset: 'America/Los_Angeles' },
            { name: 'Moscow', offset: 'Europe/Moscow' }
        ];

        // Initialize clocks
        function initializeClocks() {
            const container = document.getElementById('clockContainer');
            timezones.forEach(tz => {
                const card = document.createElement('div');
                card.className = 'clock-card';
                card.innerHTML = `<div class=\"timezone-name\">${tz.name}</div>\n                    <div class=\"timezone-offset\" id=\"offset-${tz.offset}\"></div>\n                    <div class=\"digital-clock\" id=\"clock-${tz.offset}\">--:--:--</div>\n                    <div class=\"clock-date\" id=\"date-${tz.offset}\">Loading...</div>`;
                container.appendChild(card);
            });
            updateClocks();
        }

        // Update all clocks
        function updateClocks() {
            timezones.forEach(tz => {
                updateClock(tz.offset);
            });
        }

        // Update individual clock
        function updateClock(timezone) {
            try {
                const now = new Date();
                const formatter = new Intl.DateTimeFormat('en-US', {
                    hour: '2-digit',
                    minute: '2-digit',
                    second: '2-digit',
                    timeZone: timezone,
                    hour12: false
                });
                
                const dateFormatter = new Intl.DateTimeFormat('en-US', {
                    weekday: 'short',
                    year: 'numeric',
                    month: 'short',
                    day: '2-digit',
                    timeZone: timezone
                });

                const timeString = formatter.format(now);
                const dateString = dateFormatter.format(now);
                
                // Calculate offset
                const utcDate = new Date(now.toLocaleString('en-US', { timeZone: 'UTC' }));
                const tzDate = new Date(now.toLocaleString('en-US', { timeZone: timezone }));
                const offset = (tzDate - utcDate) / (1000 * 60 * 60);
                const offsetStr = offset >= 0 ? `UTC+${offset}` : `UTC${offset}`;

                document.getElementById(`clock-${timezone}`).textContent = timeString;
                document.getElementById(`date-${timezone}`).textContent = dateString;
                document.getElementById(`offset-${timezone}`).textContent = offsetStr;
            } catch (e) {
                console.error(`Error updating clock for ${timezone}:`, e);
            }
        }

        // Update clocks every second
        window.addEventListener('load', function() {
            initializeClocks();
            setInterval(updateClocks, 1000);
        });
    </script>
</body>
</html>