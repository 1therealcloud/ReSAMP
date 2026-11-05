.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c980d8:byte
public _RwRasterClear
public loc_7faf19
.text segment byte public use32 'CODE'
_RwRasterClear:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c980d8]
sub esp, 8
xor ecx, ecx
push esi
mov esi, dword ptr [edx + eax*1 + 028h]
test esi, esi
setg cl
mov esi, ecx
test esi, esi
je short loc_7faf19
mov ecx, dword ptr [esp + 010h]
push ecx
push 0
push 0
call dword ptr [eax + 080h]
add esp, 0Ch
mov eax, esi
pop esi
add esp, 8
ret
loc_7faf19:
push 015h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, esi
pop esi
add esp, 8
ret
.text ends
end
