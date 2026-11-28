<?php
/**
 * About page: nội dung đọc từ page_contents (DB). Không hardcode chữ nội dung.
 *
 * @var array<string, array<string, mixed>> $sections
 * @var array<int, array<string, mixed>> $latestPosts
 */
$latestPosts = $latestPosts ?? [];

$text = static function (string $key) use ($sections): string {
    return trim((string) ($sections[$key]['content'] ?? ''));
};
$heading = static function (string $key) use ($sections): string {
    return trim((string) ($sections[$key]['title'] ?? ''));
};
$img = static function (string $key) use ($sections): string {
    return trim((string) ($sections[$key]['image'] ?? ''));
};
$imgUrl = static function (string $path): string {
    $clean = ltrim($path, '/');
    return strpos($clean, 'uploads/') === 0 ? base_url($clean) : asset($clean);
};

$heroTitle = $heading('hero');
$heroImage = $img('hero');
$introKeys = ['intro_1', 'intro_2', 'intro_3'];
$storyKeys = ['journey', 'who_we_are'];
$testimonialKeys = ['testimonial_1', 'testimonial_2', 'testimonial_3', 'testimonial_4'];
$featureIcons = ['calendar-event', 'bag', 'gift', 'arrow-repeat'];

$introItems = [];
foreach ($introKeys as $key) {
    $content = $text($key);
    if ($content !== '') {
        $introItems[] = $content;
    }
}

$testimonials = [];
foreach ($testimonialKeys as $key) {
    $quote = $text($key);
    $author = $heading($key);
    if ($quote !== '' || $author !== '') {
        $testimonials[] = ['quote' => $quote, 'author' => $author];
    }
}

$featureRows = [];
for ($i = 1; $i <= 4; $i++) {
    $key = 'feature_' . $i;
    $title = $heading($key);
    $content = $text($key);
    if ($title !== '' || $content !== '') {
        $featureRows[] = [
            'title'   => $title,
            'content' => $content,
            'icon'    => $featureIcons[$i - 1] ?? 'arrow-repeat',
        ];
    }
}
?>
<div class="dc-page">
    <header class="dc-page-head<?= $heroImage !== '' ? ' dc-page-head--has-image' : '' ?>">
        <?php if ($heroImage !== ''): ?>
            <img class="dc-page-head__bg" src="<?= e($imgUrl($heroImage)) ?>" alt="" fetchpriority="high">
        <?php endif; ?>
        <div class="dc-page-head__content">
            <h1><?= e($heroTitle) ?></h1>
        </div>
    </header>

    <?php if ($introItems !== []): ?>
        <section class="dc-section dc-intro" aria-label="Điểm nổi bật">
            <div class="row g-3 g-lg-4">
                <?php foreach ($introItems as $idx => $content): ?>
                    <div class="col-md-4">
                        <div class="dc-intro-card h-100">
                            <span class="dc-intro-card__num" aria-hidden="true">0<?= (int) ($idx + 1) ?></span>
                            <p><?= nl2br(e($content)) ?></p>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </section>
    <?php endif; ?>

    <section class="dc-section dc-story" aria-label="Câu chuyện thương hiệu">
        <?php foreach ($storyKeys as $index => $key): ?>
            <?php
            $title = $heading($key);
            $content = $text($key);
            $image = $img($key);
            if ($title === '' && $content === '' && $image === '') {
                continue;
            }
            $reverse = $index % 2 === 1 ? ' flex-md-row-reverse' : '';
            ?>
            <article class="dc-story-card">
                <div class="row g-0 align-items-stretch<?= $reverse ?>">
                    <?php if ($image !== ''): ?>
                        <div class="col-md-6 dc-story-card__media">
                            <img src="<?= e($imgUrl($image)) ?>" alt="Ảnh minh họa: <?= e($title) ?>" loading="lazy">
                        </div>
                    <?php endif; ?>
                    <div class="<?= $image !== '' ? 'col-md-6' : 'col-12' ?> d-flex align-items-center">
                        <div class="dc-story-card__body">
                            <?php if ($title !== ''): ?><h2><?= e($title) ?></h2><?php endif; ?>
                            <?php if ($content !== ''): ?><p><?= nl2br(e($content)) ?></p><?php endif; ?>
                        </div>
                    </div>
                </div>
            </article>
        <?php endforeach; ?>
    </section>

    <?php if ($testimonials !== []): ?>
        <section class="dc-section dc-testimonials" aria-labelledby="about-testimonials-title">
            <div class="dc-section-head">
                <div>
                    <p class="dc-eyebrow">Cảm nhận khách hàng</p>
                    <h2 id="about-testimonials-title">Khách hàng nói về Decor</h2>
                </div>
            </div>
            <div class="swiper dc-testimonial-swiper" role="region" aria-label="Chứng thực của khách hàng">
                <div class="swiper-wrapper">
                    <?php foreach ($testimonials as $item): ?>
                        <div class="swiper-slide d-flex">
                            <blockquote class="dc-quote w-100">
                                <?php if ($item['quote'] !== ''): ?>
                                    <p>&ldquo;<?= e($item['quote']) ?>&rdquo;</p>
                                <?php endif; ?>
                                <?php if ($item['author'] !== ''): ?>
                                    <footer class="dc-quote__author"><?= e($item['author']) ?></footer>
                                <?php endif; ?>
                            </blockquote>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
            <div class="swiper-pagination dc-testimonial-pagination"></div>
        </section>
    <?php endif; ?>

    <?php if ($featureRows !== []): ?>
        <section class="dc-section dc-features" aria-labelledby="about-features-title">
            <div class="dc-section-head">
                <div>
                    <p class="dc-eyebrow">Dịch vụ tại Decor</p>
                    <h2 id="about-features-title">Cam kết đồng hành cùng bạn</h2>
                </div>
            </div>
            <div class="row g-3 g-lg-4">
                <?php foreach ($featureRows as $row): ?>
                    <div class="col-sm-6 col-lg-3">
                        <div class="dc-feature h-100">
                            <span class="dc-feature__badge" aria-hidden="true">
                                <svg class="bi dc-feature__icon" width="22" height="22" fill="currentColor">
                                    <use href="<?= e(asset('icons/bootstrap-icons.svg#' . $row['icon'])) ?>"></use>
                                </svg>
                            </span>
                            <?php if ($row['title'] !== ''): ?><h3><?= e($row['title']) ?></h3><?php endif; ?>
                            <?php if ($row['content'] !== ''): ?><p><?= nl2br(e($row['content'])) ?></p><?php endif; ?>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </section>
    <?php endif; ?>

    <?php if ($latestPosts !== []): ?>
        <section class="dc-section dc-posts" aria-labelledby="about-posts-title">
            <div class="dc-section-head">
                <div>
                    <p class="dc-eyebrow">Cẩm nang không gian</p>
                    <h2 id="about-posts-title">Tin tức mới nhất</h2>
                </div>
                <a class="dc-link" href="<?= e(base_url('/posts')) ?>">Xem tất cả bài viết</a>
            </div>
            <div class="row g-4">
                <?php foreach ($latestPosts as $post): ?>
                    <?php
                    $postUrl = url('posts/' . $post['slug']);
                    $thumb = trim((string) ($post['thumbnail'] ?? ''));
                    $timestamp = strtotime((string) ($post['published_at'] ?? ''));
                    $dateLabel = $timestamp === false ? '' : date('d/m/Y', $timestamp);
                    ?>
                    <div class="col-md-4">
                        <article class="dc-post h-100">
                            <?php if ($thumb !== ''): ?>
                                <a class="dc-post__media" href="<?= e($postUrl) ?>">
                                    <img src="<?= e($imgUrl($thumb)) ?>" alt="Ảnh bài viết: <?= e($post['title']) ?>" loading="lazy">
                                </a>
                            <?php endif; ?>
                            <div class="dc-post__body">
                                <p class="dc-post__meta">
                                    <span><?= e($post['category_name']) ?></span><?php if ($dateLabel !== ''): ?> / <span><?= e($dateLabel) ?></span><?php endif; ?>
                                </p>
                                <h3 class="dc-post__title">
                                    <a href="<?= e($postUrl) ?>"><?= e($post['title']) ?></a>
                                </h3>
                                <?php if ((string) $post['excerpt'] !== ''): ?>
                                    <p class="dc-post__excerpt"><?= e($post['excerpt']) ?></p>
                                <?php endif; ?>
                                <a class="dc-post__more" href="<?= e($postUrl) ?>">Đọc thêm</a>
                            </div>
                        </article>
                    </div>
                <?php endforeach; ?>
            </div>
        </section>
    <?php endif; ?>
</div>
