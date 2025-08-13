'use client';

import { createContext, useContext, useState, ReactNode } from 'react';

interface ClearDataModalContextType {
  isOpen: boolean;
  openModal: () => void;
  closeModal: () => void;
}

const ClearDataModalContext = createContext<ClearDataModalContextType | undefined>(undefined);

export function ClearDataModalProvider({ children }: { children: ReactNode }) {
  const [isOpen, setIsOpen] = useState(false);

  const openModal = () => setIsOpen(true);
  const closeModal = () => setIsOpen(false);

  return (
    <ClearDataModalContext.Provider value={{ isOpen, openModal, closeModal }}>
      {children}
    </ClearDataModalContext.Provider>
  );
}

export function useClearDataModal() {
  const context = useContext(ClearDataModalContext);
  if (context === undefined) {
    throw new Error('useClearDataModal must be used within a ClearDataModalProvider');
  }
  return context;
}
