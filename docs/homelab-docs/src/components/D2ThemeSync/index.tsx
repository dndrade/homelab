/**
 * D2 Diagram Component for Docusaurus 3
 * 
 * No color manipulation needed - SVGs inherit colors from CSS
 * 
 * Usage in your .md/.mdx files:
 * import D2Diagram from '@site/src/components/D2Diagram';
 * 
 * <D2Diagram src="/diagrams/my-system.svg" alt="System Architecture" />
 */

import React from 'react';
import styles from './styles.module.css';

interface D2DiagramProps {
  src: string;
  alt?: string;
  title?: string;
}

/**
 * D2Diagram Component
 * 
 * Renders a D2 SVG diagram that adapts to Docusaurus theme
 */
const D2Diagram: React.FC<D2DiagramProps> = ({
  src,
  alt = 'D2 Diagram',
  title,
}) => {
  return (
    <div className={styles.d2Container} title={title}>
      <img
        src={src}
        alt={alt}
        className={styles.d2Diagram}
        loading="lazy"
      />
    </div>
  );
};

export default D2Diagram;