#ifndef MATCHING_H
#define MATCHING_H

#include <QString>

namespace Aida
{
/*!
 * @brief Отдельный элемент соотнесения
 */
struct Matching
{
    enum Type
    {
        Text = 0,
        Image = 1,
    };
    /*!
     * @brief Тип соотнесения.
     */
    Type _type = Type::Text;
    /*!
     * @brief Слой из Figma.
     */
    QString _layer;
    /*!
     * @brief Колонка из данных.
     */
    QString _column;
    /*!
     * @brief Дополнение к соотнесению
     */
    QString _addition;
};
}; // namespace Aida

#endif // MATCHING_H
