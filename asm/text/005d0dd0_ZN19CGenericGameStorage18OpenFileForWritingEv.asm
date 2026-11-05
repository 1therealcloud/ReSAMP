.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN19CGenericGameStorage13ms_FileHandleE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage16ms_ValidSaveNameE:byte
extern _ZN19CGenericGameStorage16ms_WorkBufferPosE:byte
extern _ZN19CGenericGameStorage17ms_WorkBufferSizeE:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _Znaj:near
extern aWb:byte
public _ZN19CGenericGameStorage18OpenFileForWritingEv
public loc_5d0dfa
public loc_5d0e20
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage18OpenFileForWritingEv:
push offset aWb
push offset _ZN19CGenericGameStorage16ms_ValidSaveNameE
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
xor ecx, ecx
add esp, 8
cmp eax, ecx
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE], eax
jne short loc_5d0dfa
mov dword ptr ds:[PcSaveHelper], 4
xor al, al
ret
loc_5d0dfa:
cmp dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], ecx
mov dword ptr ds:[_ZN19CGenericGameStorage16ms_WorkBufferPosE], ecx
mov dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], ecx
jne short loc_5d0e20
push 0C801h
call near ptr _Znaj
add esp, 4
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], eax
loc_5d0e20:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
