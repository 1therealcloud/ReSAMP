.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN19CGenericGameStorage10ms_FilePosE:byte
extern _ZN19CGenericGameStorage10ms_bFailedE:byte
extern _ZN19CGenericGameStorage11ms_FileSizeE:byte
extern _ZN19CGenericGameStorage13ms_FileHandleE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage16ms_WorkBufferPosE:byte
extern _ZN19CGenericGameStorage17ms_WorkBufferSizeE:byte
extern _ZN19CGenericGameStorage9CloseFileEv:near
extern _ZN8CFileMgr17GetErrorReadWriteEi:near
extern _ZN8CFileMgr4ReadEiPci:near
public _ZN19CGenericGameStorage14LoadWorkBufferEv
public loc_5d10bc
public loc_5d10dd
public loc_5d1134
public loc_5d113b
public loc_5d1158
public loc_5d115f
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage14LoadWorkBufferEv:
mov al, byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE]
test al, al
je short loc_5d10bc
xor al, al
ret
loc_5d10bc:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage16ms_WorkBufferPosE]
push esi
mov esi, dword ptr ds:[_ZN19CGenericGameStorage11ms_FileSizeE]
lea ecx, [eax + 0C800h]
cmp ecx, esi
push edi
jbe short loc_5d1134
sub esi, eax
test esi, esi
jbe near ptr loc_5d115f
loc_5d10dd:
lea edx, [esi + 3]
and edx, 0FFFFFFFCh
cmp esi, edx
jne short loc_5d115f
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push esi
push eax
push ecx
call near ptr _ZN8CFileMgr4ReadEiPci
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push edx
mov edi, eax
call near ptr _ZN8CFileMgr17GetErrorReadWriteEi
add esp, 010h
test eax, eax
jne short loc_5d113b
cmp edi, esi
jne short loc_5d113b
mov eax, dword ptr ds:[_ZN19CGenericGameStorage16ms_WorkBufferPosE]
add eax, esi
pop edi
mov dword ptr ds:[_ZN19CGenericGameStorage16ms_WorkBufferPosE], eax
mov dword ptr ds:[_ZN19CGenericGameStorage10ms_FilePosE], esi
mov dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], 0
mov al, 1
pop esi
ret
loc_5d1134:
mov esi, 0C800h
jmp short loc_5d10dd
loc_5d113b:
mov dword ptr ds:[PcSaveHelper], 5
call near ptr _ZN19CGenericGameStorage9CloseFileEv
test al, al
jne short loc_5d1158
mov dword ptr ds:[PcSaveHelper], 6
loc_5d1158:
mov byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE], 1
loc_5d115f:
pop edi
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
