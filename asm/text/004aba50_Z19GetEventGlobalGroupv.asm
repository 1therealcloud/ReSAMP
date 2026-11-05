.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV17CEventGlobalGroup:byte
extern _Znwj:near
extern _globalEvents:byte
public _Z19GetEventGlobalGroupv
public loc_4aba93
public loc_4aba9c
.text segment byte public use32 'CODE'
_Z19GetEventGlobalGroupv:
mov eax, dword ptr ds:[_globalEvents]
test eax, eax
jne short loc_4aba9c
push 04Ch
call near ptr _Znwj
mov edx, eax
add esp, 4
test edx, edx
je short loc_4aba93
push edi
xor eax, eax
lea edi, [edx + 0Ch]
mov ecx, 010h
mov dword ptr [edx + 4], 0
mov dword ptr [edx + 8], 0
rep stosd
mov eax, edx
mov dword ptr [edx], offset _ZTV17CEventGlobalGroup
pop edi
mov dword ptr ds:[_globalEvents], eax
ret
loc_4aba93:
xor edx, edx
mov eax, edx
mov dword ptr ds:[_globalEvents], eax
loc_4aba9c:
ret
db 090h,090h,090h
.text ends
end
