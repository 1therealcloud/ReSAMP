.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _pl253F2F3_Offset:byte
public _plugin_253F2F3_read
.text segment byte public use32 'CODE'
_plugin_253F2F3_read:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[_pl253F2F3_Offset]
push esi
mov esi, dword ptr [esp + 8]
push eax
add edx, ecx
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
