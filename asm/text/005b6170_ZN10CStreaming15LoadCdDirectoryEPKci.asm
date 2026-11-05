.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory7AddItemERKNS_13DirectoryInfoE:near
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming19ms_pExtraObjectsDirE:byte
extern _ZN10CStreaming22ms_streamingBufferSizeE:byte
extern _ZN11CTheScripts15StreamedScriptsE:byte
extern _ZN12CAnimManager17RegisterAnimBlockEPKc:near
extern _ZN14CStreamingInfo16GetCdPosnAndSizeERjS0_:near
extern _ZN14CStreamingInfo16SetCdPosnAndSizeEjj:near
extern _ZN16CStreamedScripts14RegisterScriptEPKc:near
extern _ZN17CVehicleRecording21RegisterRecordingFileEPKc:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CColStore10AddColSlotEPKc:near
extern _ZN9CColStore11FindColSlotEPKc:near
extern _ZN9CIplStore10AddIplSlotEPKc:near
extern _ZN9CIplStore11FindIplSlotEPKc:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern aCol:byte
extern aD:byte
extern aDat:byte
extern aDff:byte
extern aIfp:byte
extern aIpl:byte
extern aRrr:byte
extern aScm:byte
extern aTxd:byte
extern mode:byte
extern sscanf:near
extern strchr:near
extern strncasecmp:near
extern sub_4c9360:near
extern unk_8e4cc4:byte
extern unk_8e4cc6:byte
extern unk_8e4cc7:byte
public _ZN10CStreaming15LoadCdDirectoryEPKci
public loc_5b61d0
public loc_5b61fd
public loc_5b6284
public loc_5b62ce
public loc_5b62dc
public loc_5b6313
public loc_5b6321
public loc_5b6358
public loc_5b6366
public loc_5b63a3
public loc_5b63cf
public loc_5b63fb
public loc_5b6429
public loc_5b6431
public loc_5b6435
public loc_5b6475
public loc_5b64aa
public loc_5b64ae
public loc_5b64b2
public loc_5b64b5
public loc_5b64c4
public loc_5b64d6
.text segment byte public use32 'CODE'
_ZN10CStreaming15LoadCdDirectoryEPKci:
sub esp, 03Ch
mov eax, dword ptr [esp + 040h]
push ebx
push ebp
push esi
push offset mode
push eax
or ebp, 0FFFFFFFFh
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
xor ebx, ebx
add esp, 8
cmp esi, ebx
mov dword ptr [esp + 014h], esi
jle near ptr loc_5b64d6
push 4
lea ecx, [esp + 024h]
push ecx
push esi
mov byte ptr [esp + 02Ch], bl
mov dword ptr [esp + 02Dh], ebx
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea edx, [esp + 020h]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
mov eax, dword ptr [esp + 028h]
add esp, 018h
cmp eax, ebx
je near ptr loc_5b64c4
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b61d0:
mov edi, dword ptr [esp + 014h]
push 020h
lea eax, [esp + 030h]
push eax
dec edi
push esi
mov dword ptr [esp + 020h], edi
call near ptr _ZN8CFileMgr4ReadEiPci
movzx eax, word ptr [esp + 03Ch]
mov ecx, dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE]
add esp, 0Ch
cmp eax, ecx
jle short loc_5b61fd
mov dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE], eax
loc_5b61fd:
lea ecx, [esp + 034h]
push 02Eh
push ecx
mov byte ptr [esp + 053h], bl
call near ptr strchr
mov edi, eax
add esp, 8
cmp edi, ebx
je near ptr loc_5b64ae
mov edx, edi
lea eax, [esp + 034h]
sub edx, eax
cmp edx, 014h
jg near ptr loc_5b64ae
push 3
lea esi, [edi + 1]
push offset aDff
push esi
mov byte ptr [edi], bl
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b6284
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
jne near ptr loc_5b6431
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 02Ch]
shl eax, 018h
or ecx, eax
mov dword ptr [esp + 02Ch], ecx
lea ecx, [esp + 02Ch]
push ecx
mov ecx, dword ptr ds:[_ZN10CStreaming19ms_pExtraObjectsDirE]
call near ptr _ZN10CDirectory7AddItemERKNS_13DirectoryInfoE
jmp near ptr loc_5b64b2
loc_5b6284:
push 3
push offset aTxd
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b62dc
lea edx, [esp + 034h]
push edx
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
cmp eax, -1
mov dword ptr [esp + 010h], eax
jne short loc_5b62ce
lea eax, [esp + 034h]
push eax
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
push eax
lea ecx, [esp + 03Ch]
push ecx
mov dword ptr [esp + 01Ch], eax
call near ptr sub_4c9360
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
loc_5b62ce:
add eax, 04E20h
mov dword ptr [esp + 010h], eax
jmp near ptr loc_5b6435
loc_5b62dc:
push 3
push offset aCol
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b6321
lea edx, [esp + 034h]
push edx
call near ptr _ZN9CColStore11FindColSlotEPKc
add esp, 4
cmp eax, -1
mov dword ptr [esp + 010h], eax
jne short loc_5b6313
lea eax, [esp + 034h]
push eax
call near ptr _ZN9CColStore10AddColSlotEPKc
add esp, 4
loc_5b6313:
add eax, 061A8h
mov dword ptr [esp + 010h], eax
jmp near ptr loc_5b6435
loc_5b6321:
push 3
push offset aIpl
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b6366
lea ecx, [esp + 034h]
push ecx
call near ptr _ZN9CIplStore11FindIplSlotEPKc
add esp, 4
cmp eax, -1
mov dword ptr [esp + 010h], eax
jne short loc_5b6358
lea edx, [esp + 034h]
push edx
call near ptr _ZN9CIplStore10AddIplSlotEPKc
add esp, 4
loc_5b6358:
add eax, 062A7h
mov dword ptr [esp + 010h], eax
jmp near ptr loc_5b6435
loc_5b6366:
push 3
push offset aDat
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b63a3
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 03Dh]
push offset aD
push ecx
call near ptr sscanf
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
add eax, 063A7h
mov dword ptr [esp + 010h], eax
jmp near ptr loc_5b6435
loc_5b63a3:
push 3
push offset aIfp
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b63cf
lea edx, [esp + 034h]
push edx
call near ptr _ZN12CAnimManager17RegisterAnimBlockEPKc
add esp, 4
add eax, 063E7h
mov dword ptr [esp + 010h], eax
jmp short loc_5b6435
loc_5b63cf:
push 3
push offset aRrr
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b63fb
lea eax, [esp + 034h]
push eax
call near ptr _ZN17CVehicleRecording21RegisterRecordingFileEPKc
add esp, 4
add eax, 0649Bh
mov dword ptr [esp + 010h], eax
jmp short loc_5b6435
loc_5b63fb:
push 3
push offset aScm
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_5b6429
lea ecx, [esp + 034h]
push ecx
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
call near ptr _ZN16CStreamedScripts14RegisterScriptEPKc
add eax, 06676h
mov dword ptr [esp + 010h], eax
jmp short loc_5b6435
loc_5b6429:
mov byte ptr [edi], 02Eh
jmp near ptr loc_5b64b2
loc_5b6431:
mov eax, dword ptr [esp + 010h]
loc_5b6435:
lea edx, [esp + 01Ch]
push edx
lea ecx, [esp + 024h]
push ecx
lea ecx, [eax + eax*4]
lea ecx, [ecx*4 + _ZN10CStreaming16ms_aInfoForModelE]
call near ptr _ZN14CStreamingInfo16GetCdPosnAndSizeERjS0_
test al, al
jne short loc_5b64b2
mov eax, dword ptr [esp + 010h]
mov cx, word ptr [esp + 032h]
mov dl, byte ptr [esp + 054h]
lea eax, [eax + eax*4]
shl eax, 2
cmp cx, bx
mov byte ptr [eax + unk_8e4cc7], dl
je short loc_5b6475
mov word ptr [esp + 030h], cx
loc_5b6475:
movzx ecx, word ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
push ecx
push edx
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
call near ptr _ZN14CStreamingInfo16SetCdPosnAndSizeEjj
cmp ebp, -1
mov eax, dword ptr [esp + 010h]
lea ecx, [eax + eax*4]
mov byte ptr [ecx*4 + unk_8e4cc6], bl
je short loc_5b64aa
lea edx, [ebp + ebp*4]
mov word ptr [edx*4 + unk_8e4cc4], ax
loc_5b64aa:
mov ebp, eax
jmp short loc_5b64b5
loc_5b64ae:
mov byte ptr [esp + 04Bh], bl
loc_5b64b2:
or ebp, 0FFFFFFFFh
loc_5b64b5:
cmp dword ptr [esp + 014h], ebx
mov esi, dword ptr [esp + 018h]
jne near ptr loc_5b61d0
pop edi
loc_5b64c4:
mov edx, dword ptr [esp + 010h]
dec edx
push esi
mov dword ptr [esp + 014h], edx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_5b64d6:
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h
.text ends
end
