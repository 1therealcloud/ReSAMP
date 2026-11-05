.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DefaultPCSaveFileName:byte
extern PcSaveHelper:byte
extern _ZN19CGenericGameStorage10ms_FilePosE:byte
extern _ZN19CGenericGameStorage11ms_FileSizeE:byte
extern _ZN19CGenericGameStorage13ms_FileHandleE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage15ms_LoadFileNameE:byte
extern _ZN19CGenericGameStorage16ms_WorkBufferPosE:byte
extern _ZN19CGenericGameStorage17ms_WorkBufferSizeE:byte
extern _ZN19CGenericGameStorage23ms_LoadFileNameWithPathE:byte
extern _ZN8CFileMgr12GetTotalSizeEi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _Znaj:near
extern aSIS:byte
extern a_b:byte
extern mode:byte
extern sprintf:near
public _ZN19CGenericGameStorage18OpenFileForReadingEPcj
public loc_5d0d30
public loc_5d0d5c
public loc_5d0d84
public loc_5d0dc6
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage18OpenFileForReadingEPcj:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5d0d5c
mov edx, offset _ZN19CGenericGameStorage15ms_LoadFileNameE
sub edx, eax
nop
loc_5d0d30:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5d0d30
mov eax, dword ptr [esp + 8]
push offset a_b
inc eax
push eax
push offset DefaultPCSaveFileName
push offset aSIS
push offset _ZN19CGenericGameStorage23ms_LoadFileNameWithPathE
call near ptr sprintf
add esp, 014h
loc_5d0d5c:
push offset mode
push offset _ZN19CGenericGameStorage15ms_LoadFileNameE
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 8
test eax, eax
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE], eax
jne short loc_5d0d84
mov dword ptr ds:[PcSaveHelper], 4
xor al, al
ret
loc_5d0d84:
push eax
call near ptr _ZN8CFileMgr12GetTotalSizeEi
mov dword ptr ds:[_ZN19CGenericGameStorage11ms_FileSizeE], eax
mov eax, 0C800h
mov dword ptr ds:[_ZN19CGenericGameStorage10ms_FilePosE], eax
mov dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], eax
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
add esp, 4
test eax, eax
mov dword ptr ds:[_ZN19CGenericGameStorage16ms_WorkBufferPosE], 0
jne short loc_5d0dc6
push 0C801h
call near ptr _Znaj
add esp, 4
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], eax
loc_5d0dc6:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
