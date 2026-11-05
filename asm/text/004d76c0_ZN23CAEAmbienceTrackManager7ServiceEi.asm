.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine21IsCutsceneTrackActiveEv:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN16CAEAudioHardware16SetChannelVolumeEstfh:near
extern _ZN23CAEAmbienceTrackManager18StartTrackPlaybackEv:near
extern _ZN23CAEAmbienceTrackManager28UpdateAmbienceTrackAndVolumeEv:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern dummy_4D8F50:near
extern sub_4d6df0:near
extern sub_4d88e0:near
extern sub_4d8f10:near
extern unk_ba6831:byte
public _ZN23CAEAmbienceTrackManager7ServiceEi
public loc_4d76f4
public loc_4d770b
public loc_4d7716
public loc_4d7730
public loc_4d773e
public loc_4d774d
public loc_4d7774
public loc_4d778b
public loc_4d779e
public loc_4d77c3
public loc_4d77db
public loc_4d77eb
public loc_4d77f2
public loc_4d7804
public loc_4d7823
public loc_4d7838
public loc_4d7842
public loc_4d784c
public loc_4d7854
.text segment byte public use32 'CODE'
_ZN23CAEAmbienceTrackManager7ServiceEi:
push esi
mov esi, ecx
push edi
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine21IsCutsceneTrackActiveEv
test al, al
jne short loc_4d76f4
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4d76f4
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4d76f4
mov al, byte ptr ds:[unk_ba6831]
test al, al
jne short loc_4d76f4
mov ecx, esi
call near ptr _ZN23CAEAmbienceTrackManager28UpdateAmbienceTrackAndVolumeEv
loc_4d76f4:
mov eax, dword ptr [esi + 8]
mov edi, 7
cmp eax, edi
db 0Fh,087h,048h,01h,00h,00h ; ja 0x4d784c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4d7854]
dd offset loc_4d7854
loc_4d770b:
mov al, byte ptr [esi + 2]
test al, al
je short loc_4d7716
xor eax, eax
jmp short loc_4d774d
loc_4d7716:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
jl short loc_4d773e
mov edx, dword ptr [esi + 014h]
test edx, edx
mov eax, ecx
jbe short loc_4d7730
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edi, edx
add eax, edi
loc_4d7730:
add ecx, 01B58h
cmp eax, ecx
jg short loc_4d774d
mov eax, ecx
jmp short loc_4d774d
loc_4d773e:
push 0927C0h
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
loc_4d774d:
mov edx, dword ptr [esi + 020h]
xor ecx, ecx
mov cl, byte ptr [esi + 028h]
push 0
push 0
push ecx
push eax
push -1
push edx
mov ecx, offset AEAudioHardware
call near ptr sub_4d8f10
pop edi
mov dword ptr [esi + 8], 1
pop esi
ret 4
loc_4d7774:
cmp dword ptr [esp + 0Ch], -2
jne near ptr loc_4d784c
pop edi
mov dword ptr [esi + 8], 2
pop esi
ret 4
loc_4d778b:
mov ecx, esi
call near ptr _ZN23CAEAmbienceTrackManager18StartTrackPlaybackEv
pop edi
mov dword ptr [esi + 8], 3
pop esi
ret 4
loc_4d779e:
mov ecx, esi
call near ptr sub_4d6df0
mov eax, dword ptr [esi + 018h]
xor ecx, ecx
mov cx, word ptr [esi + 4]
push 0
push eax
push 0
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
pop edi
pop esi
ret 4
loc_4d77c3:
mov edx, dword ptr [esi + 020h]
cmp edx, dword ptr [esi + 0Ch]
jne short loc_4d77db
mov dword ptr [esi + 010h], 0FFFFFFFFh
mov dword ptr [esi + 014h], 0
jmp short loc_4d77eb
loc_4d77db:
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 014h], ecx
loc_4d77eb:
mov dword ptr [esi + 018h], 0C2C80000h
loc_4d77f2:
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8F50
mov dword ptr [esi + 8], edi
pop edi
pop esi
ret 4
loc_4d7804:
xor edx, edx
mov dx, word ptr [esi + 4]
push 0
mov ecx, offset AEAudioHardware
push edx
call near ptr sub_4d88e0
pop edi
mov dword ptr [esi + 8], 6
pop esi
ret 4
loc_4d7823:
mov eax, dword ptr [esp + 0Ch]
cmp eax, -6
jne short loc_4d7838
pop edi
mov dword ptr [esi + 8], 8
pop esi
ret 4
loc_4d7838:
cmp eax, -7
je short loc_4d7842
cmp eax, -2
jne short loc_4d784c
loc_4d7842:
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8F50
loc_4d784c:
pop edi
pop esi
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d7854:
dd offset loc_4d770b
dd offset loc_4d7774
dd offset loc_4d778b
dd offset loc_4d779e
dd offset loc_4d77c3
dd offset loc_4d7804
dd offset loc_4d77f2
dd offset loc_4d7823
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
