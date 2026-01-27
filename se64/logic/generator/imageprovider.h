#ifndef IMAGEPROVIDER_H
#define IMAGEPROVIDER_H

#include <QImage>
#include <QQuickImageProvider>

namespace Aida
{
class ImageProvider : public QQuickImageProvider
{
  public:
    ImageProvider() : QQuickImageProvider(QQuickImageProvider::Image)
    {
    }

    void setImage(const QImage& img)
    {
        m_image = img;
    }

    QImage requestImage(const QString&, QSize* size, const QSize&) override
    {
        if (size)
        {
            *size = m_image.size();
        }
        return m_image;
    }

  private:
    QImage m_image;
};
} // namespace Aida

#endif // IMAGEPROVIDER_H
