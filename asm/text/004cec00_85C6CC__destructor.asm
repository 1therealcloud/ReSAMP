.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _vmt_85C6CC:byte
public _85C6CC__destructor
public loc_4cec14
.text segment byte public use32 'CODE'
_85C6CC__destructor:
mov dword ptr [ecx], offset _vmt_85C6CC
mov ecx, dword ptr [ecx + 0Ch]
test ecx, ecx
je short loc_4cec14
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
pop ecx
loc_4cec14:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
