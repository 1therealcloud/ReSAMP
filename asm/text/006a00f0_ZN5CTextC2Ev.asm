.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GxtErrorString:byte
public _ZN5CTextC2Ev
.text segment byte public use32 'CODE'
_ZN5CTextC2Ev:
mov edx, ecx
xor eax, eax
mov dword ptr [edx], eax
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], eax
mov dword ptr [edx + 010h], eax
mov dword ptr [edx + 014h], eax
mov dword ptr [edx + 018h], eax
mov dword ptr [edx + 01Ch], eax
mov word ptr [edx + 0A8Ch], ax
mov byte ptr [edx + 023h], al
mov byte ptr [edx + 021h], al
mov byte ptr [edx + 020h], 065h
push edi
mov dword ptr [edx + 024h], eax
mov dword ptr [edx + 028h], eax
mov ecx, 6
mov edi, offset GxtErrorString
rep stosd
stosb
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
