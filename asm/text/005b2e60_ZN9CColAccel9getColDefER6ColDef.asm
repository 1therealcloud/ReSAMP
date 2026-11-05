.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel11m_colBoundsE:byte
extern _ZN9CColAccel15m_iNumColBoundsE:byte
public _ZN9CColAccel9getColDefER6ColDef
.text segment byte public use32 'CODE'
_ZN9CColAccel9getColDefER6ColDef:
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
mov ecx, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
sub esp, 018h
push esi
lea eax, [eax + eax*2]
lea esi, [ecx + eax*8]
mov eax, dword ptr [esp + 020h]
push edi
mov ecx, 6
lea edi, [esp + 8]
rep movsd
mov ecx, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx + 0Ch], ecx
mov cx, word ptr [esp + 01Ah]
mov dx, word ptr [esp + 018h]
mov word ptr [eax + 024h], cx
mov ecx, dword ptr [esp + 01Ch]
mov word ptr [eax + 022h], dx
mov byte ptr [eax + 02Ah], cl
mov byte ptr [eax + 02Bh], ch
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
inc eax
pop edi
mov dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE], eax
pop esi
add esp, 018h
ret
db 090h
.text ends
end
