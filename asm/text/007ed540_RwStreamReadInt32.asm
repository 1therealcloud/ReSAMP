.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z8_rwerroriz:near
public _RwStreamReadInt32
public loc_7ed589
.text segment byte public use32 'CODE'
_RwStreamReadInt32:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push eax
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
test eax, eax
jne short loc_7ed589
push 08000001Ah
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
loc_7ed589:
mov eax, esi
pop esi
add esp, 8
ret
.text ends
end
