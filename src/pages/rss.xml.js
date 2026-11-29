import rss from '@astrojs/rss';
import { getCollection } from 'astro:content';

export async function GET(context) {
  const posts = (await getCollection('blog', ({ data }) => !data.draft)).sort(
    (a, b) => new Date(b.data.date).getTime() - new Date(a.data.date).getTime(),
  );

  return rss({
    title: 'Spatia Blog',
    description:
      'Essays from the team building spatial intelligence for robots in manufacturing.',
    site: context.site,
    items: posts.map((post) => ({
      title: post.data.title,
      pubDate: post.data.date,
      description: post.data.seoDescription ?? post.data.description,
      link: `/blog/${post.id.replace(/\.md$/, '')}/`,
    })),
    customData: '<language>en</language>',
  });
}
