.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public sub_803760
.text segment byte public use32 'CODE'
sub_803760:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
lea edx, [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
push edx
push esi
call dword ptr [eax + 054h]
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
