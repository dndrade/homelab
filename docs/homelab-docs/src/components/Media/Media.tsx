import React, { useState } from 'react';
import styles from './Media.module.css';

interface MediaProps {
  src: string;
  alt: string;
  caption?: string;
  width?: string | number;
}

export default function Media({ src, alt, caption, width = '100%' }: MediaProps) {
  const [isOpen, setIsOpen] = useState(false);

  return (
    <>
      <figure className={styles.mediaWrapper}>
        <div className={styles.mediaContainer} style={{ width }}>
          <img 
            src={src} 
            alt={alt}
            className={styles.media}
            onClick={() => setIsOpen(true)}
          />
        </div>
        {caption && (
          <figcaption className={styles.caption}>
            {caption}
          </figcaption>
        )}
      </figure>

      {/* Lightbox Modal */}
      {isOpen && (
        <div className={styles.lightboxOverlay} onClick={() => setIsOpen(false)}>
          <div className={styles.lightboxContent} onClick={(e) => e.stopPropagation()}>
            <button 
              className={styles.closeButton}
              onClick={() => setIsOpen(false)}
              aria-label="Close"
            >
              ✕
            </button>
            <img 
              src={src} 
              alt={alt}
              className={styles.lightboxImage}
            />
          </div>
        </div>
      )}
    </>
  );
}