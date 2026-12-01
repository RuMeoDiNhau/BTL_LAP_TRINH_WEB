<?php
/**
 * FAQ page: nội dung đọc từ DB (page_contents, faqs, settings). Nhãn/placeholder form giữ cố định.
 *
 * @var array<string, array<string, mixed>> $sections
 * @var array<int, array<string, mixed>> $faqs
 * @var array<string, string> $errors
 * @var array<string, string> $old
 * @var string $formError
 * @var array<string, string> $settings phone/email/address
 */
$errors = $errors ?? [];
$old = $old ?? [];
$formError = $formError ?? '';
$settings = $settings ?? [];
$search = trim((string) ($search ?? ''));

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
$introTitle = $heading('intro');
$introText = $text('intro');
$askTitle = $heading('ask');
$askText = $text('ask');

$email = trim((string) ($settings['email'] ?? ''));
$phone = trim((string) ($settings['phone'] ?? ''));
$address = trim((string) ($settings['address'] ?? ''));

$fieldValue = static function (string $key) use ($old): string {
    return e((string) ($old[$key] ?? ''));
};
$fieldClass = static function (string $key) use ($errors): string {
    return 'form-control' . (isset($errors[$key]) ? ' is-invalid' : '');
};
$fieldInvalid = static function (string $key) use ($errors): string {
    return isset($errors[$key]) ? ' aria-invalid="true"' : '';
};
$errorSpan = static function (string $key) use ($errors): string {
    $message = isset($errors[$key]) ? e((string) $errors[$key]) : '';
    return '<small class="field-error" id="faq-' . e($key) . '-error" role="alert">' . $message . '</small>';
};
?>
<div class="dc-page">
    <header class="dc-page-head<?= $heroImage !== '' ? ' dc-page-head--has-image' : '' ?>">
        <?php if ($heroImage !== ''): ?>
            <img class="dc-page-head__bg" src="<?= e($imgUrl($heroImage)) ?>" alt="" fetchpriority="high">
        <?php endif; ?>
        <div class="dc-page-head__content">
            <h1><?= e($heroTitle) ?></h1>
            <?php if ($introText !== ''): ?>
                <p class="dc-page-head__lead"><?= nl2br(e($introText)) ?></p>
            <?php endif; ?>
        </div>
    </header>

    <section class="dc-section dc-faq" aria-label="Danh sách câu hỏi và biểu mẫu gửi thắc mắc">
        <div class="row g-4 align-items-start">
            <div class="col-lg-7">
                <?php if ($introTitle !== ''): ?>
                    <h2 class="dc-faq__title"><?= e($introTitle) ?></h2>
                <?php endif; ?>

                <?php if ($search !== ''): ?>
                    <div class="dc-faq__search-note">
                        <span>Kết quả cho &ldquo;<?= e($search) ?>&rdquo; (<?= count($faqs) ?> câu)</span>
                        <a class="dc-link" href="<?= e(url('faq')) ?>">Xem tất cả</a>
                    </div>
                <?php endif; ?>

                <?php if ($faqs === []): ?>
                    <div class="dc-empty">
                        <?php if ($search !== ''): ?>
                            <p>Không tìm thấy câu hỏi phù hợp với từ khóa &ldquo;<?= e($search) ?>&rdquo;.</p>
                        <?php else: ?>
                            <p>Các câu hỏi thường gặp đang được cập nhật.</p>
                        <?php endif; ?>
                    </div>
                <?php else: ?>
                    <div class="accordion dc-accordion" id="accordion-box">
                        <?php foreach ($faqs as $index => $faq): ?>
                            <?php
                            $faqId = (int) $faq['id'];
                            $headingId = 'faq-heading-' . $faqId;
                            $collapseId = 'faq-collapse-' . $faqId;
                            $expanded = $index === 0;
                            ?>
                            <div class="accordion-item">
                                <h3 class="accordion-header" id="<?= e($headingId) ?>">
                                    <button class="accordion-button<?= $expanded ? '' : ' collapsed' ?>"
                                            type="button" data-bs-toggle="collapse"
                                            data-bs-target="#<?= e($collapseId) ?>"
                                            aria-expanded="<?= $expanded ? 'true' : 'false' ?>"
                                            aria-controls="<?= e($collapseId) ?>">
                                        <?= e((string) $faq['question']) ?>
                                    </button>
                                </h3>
                                <div id="<?= e($collapseId) ?>"
                                     class="accordion-collapse collapse<?= $expanded ? ' show' : '' ?>"
                                     role="region" aria-labelledby="<?= e($headingId) ?>">
                                    <div class="accordion-body">
                                        <p class="mb-0"><?= nl2br(e((string) $faq['answer'])) ?></p>
                                    </div>
                                </div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>
            </div>

            <aside class="col-lg-5">
                <div class="dc-panel">
                    <?php if ($askTitle !== ''): ?><h2 class="dc-panel__title"><?= e($askTitle) ?></h2><?php endif; ?>
                    <?php if ($askText !== ''): ?><p class="dc-panel__intro"><?= nl2br(e($askText)) ?></p><?php endif; ?>

                    <?php if ($phone !== '' || $email !== '' || $address !== ''): ?>
                        <div class="dc-faq-contact">
                            <?php if ($phone !== ''): ?>
                                <p><span>Điện thoại:</span> <a href="tel:<?= e(preg_replace('/[^0-9+]/', '', $phone)) ?>"><?= e($phone) ?></a></p>
                            <?php endif; ?>
                            <?php if ($email !== ''): ?>
                                <p><span>Email:</span> <a href="mailto:<?= e($email) ?>"><?= e($email) ?></a></p>
                            <?php endif; ?>
                            <?php if ($address !== ''): ?>
                                <p><span>Địa chỉ:</span> <?= e($address) ?></p>
                            <?php endif; ?>
                        </div>
                    <?php endif; ?>

                    <?php if ($formError !== ''): ?>
                        <div class="dc-alert" role="alert"><?= e($formError) ?></div>
                    <?php endif; ?>

                    <form id="ask-form" class="dc-faq-form" method="post"
                          action="<?= e(url('faq/ask')) ?>" novalidate>
                        <?= csrf_field() ?>

                        <div class="visually-hidden">
                            <label for="faq-website">Không điền vào ô này</label>
                            <input type="text" id="faq-website" name="website" value=""
                                   autocomplete="off" tabindex="-1">
                        </div>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label" for="faq-name">Họ và tên <span class="dc-req" aria-hidden="true">*</span></label>
                                <input type="text" id="faq-name" name="name"
                                       class="<?= e($fieldClass('name')) ?>" value="<?= $fieldValue('name') ?>"
                                       placeholder="Họ và tên" required maxlength="100" autocomplete="name"
                                       aria-describedby="faq-name-error"<?= $fieldInvalid('name') ?>
                                       data-error-required="Vui lòng nhập họ và tên."
                                       data-error-maxlength="Họ và tên tối đa 100 ký tự.">
                                <?= $errorSpan('name') ?>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label" for="faq-email">Email <span class="dc-req" aria-hidden="true">*</span></label>
                                <input type="email" id="faq-email" name="email"
                                       class="<?= e($fieldClass('email')) ?>" value="<?= $fieldValue('email') ?>"
                                       placeholder="Email của bạn" required maxlength="150" autocomplete="email"
                                       aria-describedby="faq-email-error"<?= $fieldInvalid('email') ?>
                                       data-error-required="Vui lòng nhập địa chỉ email."
                                       data-error-email="Vui lòng nhập địa chỉ email hợp lệ."
                                       data-error-maxlength="Email tối đa 150 ký tự.">
                                <?= $errorSpan('email') ?>
                            </div>

                            <div class="col-12">
                                <label class="form-label" for="faq-phone">Số điện thoại (không bắt buộc)</label>
                                <input type="tel" id="faq-phone" name="phone"
                                       class="<?= e($fieldClass('phone')) ?>" value="<?= $fieldValue('phone') ?>"
                                       placeholder="Số điện thoại" maxlength="20"
                                       pattern="[0-9+ .-]{0,20}" autocomplete="tel"
                                       aria-describedby="faq-phone-error"<?= $fieldInvalid('phone') ?>
                                       data-error-pattern="Chỉ dùng chữ số, dấu cách, + hoặc - (tối đa 20 ký tự).">
                                <?= $errorSpan('phone') ?>
                            </div>

                            <div class="col-12">
                                <label class="form-label" for="faq-subject">Chủ đề <span class="dc-req" aria-hidden="true">*</span></label>
                                <input type="text" id="faq-subject" name="subject"
                                       class="<?= e($fieldClass('subject')) ?>" value="<?= $fieldValue('subject') ?>"
                                       placeholder="Chủ đề câu hỏi" required maxlength="200"
                                       aria-describedby="faq-subject-error"<?= $fieldInvalid('subject') ?>
                                       data-error-required="Vui lòng nhập chủ đề."
                                       data-error-maxlength="Chủ đề tối đa 200 ký tự.">
                                <?= $errorSpan('subject') ?>
                            </div>

                            <div class="col-12">
                                <label class="form-label" for="faq-message">Nội dung tin nhắn <span class="dc-req" aria-hidden="true">*</span></label>
                                <textarea id="faq-message" name="message"
                                          class="<?= e($fieldClass('message')) ?>"
                                          rows="5" placeholder="Mô tả câu hỏi của bạn..." required minlength="10" maxlength="2000"
                                          aria-describedby="faq-message-error"<?= $fieldInvalid('message') ?>
                                          data-error-required="Vui lòng nhập nội dung tin nhắn."
                                          data-error-minlength="Tin nhắn phải có ít nhất 10 ký tự."
                                          data-error-maxlength="Tin nhắn tối đa 2000 ký tự."><?= $fieldValue('message') ?></textarea>
                                <?= $errorSpan('message') ?>
                            </div>

                            <div class="col-12 d-grid">
                                <button class="btn dc-btn-primary" type="submit">Gửi tin nhắn</button>
                            </div>
                        </div>
                    </form>
                </div>
            </aside>
        </div>
    </section>
</div>
