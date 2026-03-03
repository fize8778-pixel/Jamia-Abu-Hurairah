document.addeventlistener('domcontentloaded', () => {
    // mobile navigation toggle
    const mobiletoggle = document.queryselector('.mobile-toggle');
    const mainnav = document.queryselector('.main-nav');

    if (mobiletoggle && mainnav) {
        mobiletoggle.addeventlistener('click', () => {
            mainnav.classlist.toggle('active');
            // toggle icon between hamburger and close
            if (mainnav.classlist.contains('active')) {
                mobiletoggle.textcontent = '✕';
            } else {
                mobiletoggle.textcontent = '☰';
            }
        });
    }

    // close mobile menu when clicking outside
    document.addeventlistener('click', (e) => {
        if (mainnav && mainnav.classlist.contains('active') && !e.target.closest('.nav-container')) {
            mainnav.classlist.remove('active');
            mobiletoggle.textcontent = '☰';
        }
    });

    // form submissions (mocking success for static site)
    const admissionform = document.getelementbyid('admission-form');
    if (admissionform) {
        admissionform.addeventlistener('submit', (e) => {
            e.preventdefault();

            // basic validation check
            const name = document.getelementbyid('studentname').value;
            const phone = document.getelementbyid('phone').value;

            if (name && phone) {
                // in a real app, this would send data to a server
                // here we just show a success message

                // create overlay
                const overlay = document.createelement('div');
                overlay.style.csstext = `
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(0,0,0,0.7);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 1000;
                `;

                const popup = document.createelement('div');
                popup.style.csstext = `
                    background: white;
                    padding: 2.5rem;
                    border-radius: 0.5rem;
                    text-align: center;
                    max-width: 400px;
                    width: 90%;
                    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
                    border-top: 5px solid #064e3b;
                `;

                popup.innerhtml = `
                    <div style="width: 60px; height: 60px; background: #064e3b; color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2rem; margin: 0 auto 1.5rem;">✓</div>
                    <h3 style="color: #064e3b; font-size: 1.5rem; margin-bottom: 1rem;">جزاک اللہ!</h3>
                    <p style="margin-bottom: 1.5rem; font-size: 1.1rem; line-height: 1.6;">آپ کی درخواست کامیابی کے ساتھ موصول ہو گئی ہے۔ ہم جلد ہی آپ سے رابطہ کریں گے۔</p>
                    <button id="closepopup" class="btn" style="width: 100%;">ٹھیک ہے</button>
                `;

                overlay.appendchild(popup);
                document.body.appendchild(overlay);

                document.getelementbyid('closepopup').addeventlistener('click', () => {
                    document.body.removechild(overlay);
                    admissionform.reset();
                });
            }
        });
    }

    const contactform = document.getelementbyid('contact-form');
    if (contactform) {
        contactform.addeventlistener('submit', (e) => {
            e.preventdefault();

            const name = document.getelementbyid('contactname').value;
            const message = document.getelementbyid('contactmessage').value;

            if (name && message) {
                const btn = contactform.queryselector('button[type="submit"]');
                const originaltext = btn.textcontent;

                btn.textcontent = 'بھیجا جا رہا ہے...';
                btn.style.opacity = '0.7';

                // simulate network request
                settimeout(() => {
                    btn.textcontent = 'پیغام بھیج دیا گیا!';
                    btn.style.backgroundcolor = '#065f46';
                    btn.style.color = '#d4af37';
                    btn.style.opacity = '1';

                    contactform.reset();

                    settimeout(() => {
                        btn.textcontent = originaltext;
                        btn.style.backgroundcolor = '';
                        btn.style.color = '';
                    }, 3000);
                }, 1000);
            }
        });
    }

    // smooth scrolling for anchor links
    document.queryselectorall('a[href^="#"]').foreach(anchor => {
        anchor.addeventlistener('click', function (e) {
            const targetid = this.getattribute('href');
            if (targetid === '#') return;

            const targetelement = document.queryselector(targetid);
            if (targetelement) {
                e.preventdefault();
                targetelement.scrollintoview({
                    behavior: 'smooth'
                });
            }
        });
    });
});

