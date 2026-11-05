.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public sub_80ec60
public loc_80ec7e
.text segment byte public use32 'CODE'
sub_80ec60:
mov eax, dword ptr [esp + 4]
sub esp, 8
test eax, eax
je short loc_80ec7e
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
add esp, 8
ret
loc_80ec7e:
push 080000016h
mov dword ptr [esp + 4], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 4]
mov dword ptr [esp + 8], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
