.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CPlayerInfoSaveStructure7ExtractEP11CPlayerInfo
.text segment byte public use32 'CODE'
_ZN24CPlayerInfoSaveStructure7ExtractEP11CPlayerInfo:
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 0B8h], edx
mov dx, word ptr [ecx + 4]
mov word ptr [eax + 0130h], dx
mov dl, byte ptr [ecx + 6]
mov byte ptr [eax + 0DCh], dl
mov dx, word ptr [ecx + 4]
mov word ptr [eax + 0130h], dx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 0134h], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0BCh], edx
movzx dx, byte ptr [ecx + 010h]
mov word ptr [eax + 0144h], dx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 0C0h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 0C4h], edx
mov dl, byte ptr [ecx + 01Ch]
mov byte ptr [eax + 014Ch], dl
mov dl, byte ptr [ecx + 01Dh]
mov byte ptr [eax + 014Dh], dl
mov dl, byte ptr [ecx + 01Eh]
mov byte ptr [eax + 014Eh], dl
mov dl, byte ptr [ecx + 01Fh]
mov byte ptr [eax + 014Fh], dl
mov dl, byte ptr [ecx + 020h]
mov byte ptr [eax + 0150h], dl
mov dl, byte ptr [ecx + 021h]
mov byte ptr [eax + 0151h], dl
mov dl, byte ptr [ecx + 022h]
mov byte ptr [eax + 0152h], dl
mov dl, byte ptr [ecx + 023h]
mov byte ptr [eax + 0153h], dl
mov dl, byte ptr [ecx + 024h]
mov byte ptr [eax + 0154h], dl
mov cx, word ptr [ecx + 026h]
mov word ptr [eax + 0156h], cx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
