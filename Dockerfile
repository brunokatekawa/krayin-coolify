FROM webkul/krayin:latest

RUN cat > /var/www/html/laravel-crm/app/Http/Middleware/TrustProxies.php << 'EOF'
<?php
namespace App\Http\Middleware;
use Fideloper\Proxy\TrustProxies as Middleware;
use Illuminate\Http\Request;
class TrustProxies extends Middleware
{
    protected $proxies = '*';
    protected $headers = Request::HEADER_X_FORWARDED_ALL;
}
EOF

RUN grep -q 'SetEnv APP_KEY' /etc/apache2/sites-enabled/000-default.conf || \
    echo 'SetEnv APP_KEY "placeholder"' >> /etc/apache2/sites-enabled/000-default.conf

RUN cd /var/www/html/laravel-crm && php artisan package:discover --ansi
