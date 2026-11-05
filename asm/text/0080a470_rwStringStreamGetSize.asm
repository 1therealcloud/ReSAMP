.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _nullString:byte
public __rwStringStreamGetSize
public loc_80a47d
.text segment byte public use32 'CODE'
__rwStringStreamGetSize:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_80a47d
mov eax, offset _nullString
loc_80a47d:
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0120h]
add eax, 4
add esp, 4
and al, 0FCh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
