.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9bc60:byte
public sub_80eb30
public loc_80eb4f
.text segment byte public use32 'CODE'
sub_80eb30:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
cmp dword ptr [eax + 0150h], 3
jne short loc_80eb4f
mov ecx, dword ptr ds:[unk_c9bc60]
lea eax, [ecx + eax*1 + 4]
add esp, 8
ret
loc_80eb4f:
push 080000018h
mov dword ptr [esp + 4], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 4]
mov dword ptr [esp + 8], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
