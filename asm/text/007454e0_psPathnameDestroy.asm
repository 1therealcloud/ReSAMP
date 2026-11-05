.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _psPathnameDestroy
public loc_7454f7
.text segment byte public use32 'CODE'
_psPathnameDestroy:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7454f7
mov dword ptr [esp + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
jmp dword ptr [eax + 0138h]
loc_7454f7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
