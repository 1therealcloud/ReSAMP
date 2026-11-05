.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel11m_colBoundsE:byte
extern _ZN9CColAccel15m_iNumColBoundsE:byte
public _ZN9CColAccel9addColDefE6ColDef
.text segment byte public use32 'CODE'
_ZN9CColAccel9addColDefE6ColDef:
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
mov ecx, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*8]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
mov ecx, dword ptr [esp + 024h]
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
shr ecx, 010h
mov word ptr [eax + edx*8 + 010h], cx
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
mov cx, word ptr [esp + 028h]
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
mov word ptr [eax + edx*8 + 012h], cx
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
mov ecx, dword ptr [esp + 02Ch]
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
shr ecx, 010h
mov byte ptr [eax + edx*8 + 014h], cl
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
mov byte ptr [eax + edx*8 + 015h], ch
inc dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
ret
db 090h,090h,090h,090h
.text ends
end
