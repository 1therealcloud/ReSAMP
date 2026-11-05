.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9bc60:byte
public _Z16RxPipelineCreatev
public loc_8057eb
.text segment byte public use32 'CODE'
_Z16RxPipelineCreatev:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
sub esp, 8
mov edx, dword ptr [ecx + eax*1]
push 030409h
push edx
call dword ptr [eax + 0144h]
mov edx, eax
add esp, 8
test edx, edx
je short loc_8057eb
push edi
mov ecx, 0Dh
xor eax, eax
mov edi, edx
rep stosd
mov dword ptr [edx], eax
mov eax, edx
pop edi
add esp, 8
ret
loc_8057eb:
push 034h
push 080000013h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
