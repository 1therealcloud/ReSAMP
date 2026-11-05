.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24bDrawSubtitlesBeforeFadeE:byte
extern _ZN4CHud10SetMessageEPc:near
extern _ZN4CHud13SetBigMessageEPtt:near
extern _ZN9CMessages13BriefMessagesE:byte
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern _ZN9CMessages20InsertStringInStringEPtS0_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern unk_c1a7f0:byte
extern unk_c1a800:byte
extern unk_c1a804:byte
extern unk_c1a808:byte
extern unk_c1a80c:byte
extern unk_c1a810:byte
extern unk_c1a814:byte
extern unk_c1a990:byte
public _ZN9CMessages7DisplayEh
public loc_69efe0
public loc_69f03a
public loc_69f0a4
.text segment byte public use32 'CODE'
_ZN9CMessages7DisplayEh:
sub esp, 0190h
push ebx
mov bl, byte ptr [esp + 0198h]
test bl, bl
je short loc_69f03a
push esi
push edi
xor edi, edi
mov esi, offset unk_c1a990
jmp short loc_69efe0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69efe0:
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [esi - 4]
push ecx
mov ecx, dword ptr [esi - 8]
push edx
mov edx, dword ptr [esi - 0Ch]
push eax
mov eax, dword ptr [esi - 010h]
push ecx
mov ecx, dword ptr [esi - 020h]
push edx
push eax
push ecx
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
mov edx, dword ptr [esi + 8]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN9CMessages20InsertStringInStringEPtS0_
lea ecx, [esp + 034h]
push ecx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
lea edx, [esp + 038h]
push edi
push edx
call near ptr _ZN4CHud13SetBigMessageEPtt
add esp, 034h
inc edi
add esi, 0C0h
cmp di, 7
jb short loc_69efe0
pop edi
pop esi
loc_69f03a:
cmp bl, byte ptr ds:[_ZN11CTheScripts24bDrawSubtitlesBeforeFadeE]
pop ebx
jne short loc_69f0a4
mov ecx, dword ptr ds:[unk_c1a814]
mov edx, dword ptr ds:[unk_c1a810]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov eax, dword ptr ds:[unk_c1a80c]
push ecx
mov ecx, dword ptr ds:[unk_c1a808]
push edx
mov edx, dword ptr ds:[unk_c1a804]
push eax
mov eax, dword ptr ds:[unk_c1a800]
push ecx
mov ecx, dword ptr ds:[unk_c1a7f0]
push edx
push eax
push ecx
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
mov edx, dword ptr ds:[_ZN9CMessages13BriefMessagesE]
push edx
lea eax, [esp + 024h]
push eax
call near ptr _ZN9CMessages20InsertStringInStringEPtS0_
lea ecx, [esp + 028h]
push ecx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
lea edx, [esp + 02Ch]
push edx
call near ptr _ZN4CHud10SetMessageEPc
add esp, 030h
loc_69f0a4:
add esp, 0190h
ret
db 090h,090h,090h,090h,090h
.text ends
end
