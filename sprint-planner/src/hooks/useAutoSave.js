import { useEffect, useRef } from 'react';
import { saveData } from '../utils/api';

export function useAutoSave(data, delay = 500) {
  const timerRef = useRef(null);
  const isFirstRender = useRef(true);

  useEffect(() => {
    if (isFirstRender.current) {
      isFirstRender.current = false;
      return;
    }
    if (timerRef.current) clearTimeout(timerRef.current);
    timerRef.current = setTimeout(() => {
      saveData(data).catch(console.error);
    }, delay);
    return () => clearTimeout(timerRef.current);
  }, [data, delay]);
}
