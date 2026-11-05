.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RtAnimInterpolatorCreate
.text segment byte public use32 'CODE'
_RtAnimInterpolatorCreate:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, edi
mov ecx, dword ptr ds:[_RwEngineInstance]
imul eax, esi
add eax, 04Ch
push 03001Bh
push eax
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr [eax + 02Ch], edi
xor ecx, ecx
mov dword ptr [eax + 024h], esi
mov dword ptr [eax + 020h], esi
pop edi
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 014h], 0BF800000h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 028h], 0FFFFFFFFh
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 038h], eax
mov dword ptr [eax + 03Ch], ecx
mov dword ptr [eax + 044h], ecx
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 048h], ecx
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
