.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_785a3f:near
extern unk_882218:byte
public sub_7ad12b
public loc_7ad162
.text segment byte public use32 'CODE'
sub_7ad12b:
push esi
mov esi, ecx
push edi
push dword ptr [esi + 0A0h]
mov dword ptr [esi], offset unk_882218
call near ptr _ZdlPv
push dword ptr [esi + 0B8h]
call near ptr _ZdlPv
lea edi, [esi + 0108h]
mov eax, dword ptr [edi]
test eax, eax
pop ecx
pop ecx
je short loc_7ad162
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
and dword ptr [edi], 0
loc_7ad162:
pop edi
mov ecx, esi
pop esi
jmp near ptr sub_785a3f
.text ends
end
