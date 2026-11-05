.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage13ms_FileHandleE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdaPv:near
public _ZN19CGenericGameStorage9CloseFileEv
public loc_5d0e4c
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage9CloseFileEv:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
test eax, eax
je short loc_5d0e4c
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], 0
loc_5d0e4c:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
neg eax
sbb al, al
inc al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
