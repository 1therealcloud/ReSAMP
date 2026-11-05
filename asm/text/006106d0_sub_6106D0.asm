.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern unk_c0bc5c:byte
public _sub_6106D0
.text segment byte public use32 'CODE'
_sub_6106D0:
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx edx, byte ptr [ecx + 8]
movzx eax, byte ptr [ecx + 9]
add eax, edx
movzx edx, byte ptr [ecx + 7]
add eax, edx
movzx edx, byte ptr [ecx + 6]
add eax, edx
movzx edx, byte ptr [ecx + 5]
add eax, edx
movzx edx, byte ptr [ecx + 4]
add eax, edx
movzx edx, byte ptr [ecx + 3]
add eax, edx
movzx edx, byte ptr [ecx + 2]
add eax, edx
movzx edx, byte ptr [ecx + 1]
movzx ecx, byte ptr [ecx]
add eax, edx
add eax, ecx
cmp eax, 014h
setg dl
mov byte ptr ds:[unk_c0bc5c], dl
ret
db 090h,090h,090h,090h
.text ends
end
