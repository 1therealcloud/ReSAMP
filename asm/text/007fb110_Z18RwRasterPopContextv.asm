.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c980d8:byte
public _Z18RwRasterPopContextv
.text segment byte public use32 'CODE'
_Z18RwRasterPopContextv:
mov ecx, dword ptr ds:[unk_c980d8]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push edi
mov eax, dword ptr [ecx + edx*1 + 028h]
push 0
lea esi, [eax - 1]
mov dword ptr [ecx + edx*1 + 028h], esi
mov ecx, dword ptr ds:[unk_c980d8]
lea edx, [ecx + eax*4]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [ecx + eax*1 + 028h]
mov esi, dword ptr [edx + eax*1]
mov edx, dword ptr [eax + 074h]
lea ecx, [ecx + edi*4]
mov eax, dword ptr [ecx + eax*1]
push eax
push 0
call edx
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
