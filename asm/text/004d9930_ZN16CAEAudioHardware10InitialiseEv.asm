.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern InitializeUtrax:near
extern _ZN14CAETrackLoader10InitialiseEv:near
extern _ZN14CAETrackLoaderC2Ev:near
extern _ZN15CAEAudioChannel9SetVolumeEf:near
extern _ZN15CAEStreamThread10InitialiseEP19CAEStreamingChannel:near
extern _ZN15CAEStreamThread5StartEv:near
extern _ZN16CAEStaticChannelC2Etjt:near
extern _ZN19CAESmoothFadeThread10InitialiseEv:near
extern _ZN19CAESmoothFadeThread5StartEv:near
extern _ZN19CAEStreamingChannel10InitialiseEv:near
extern _ZN19CAEStreamingChannelC2Et:near
extern _Znwj:near
extern __imp__CoInitialize@4:byte
extern __imp__EAXDirectSoundCreate8@12:byte
extern __imp__Sleep@4:byte
extern _eh_handler_4d9930:near
extern _startUtraxThread:near
extern dummy_4DFB10:near
extern sub_4d9640:near
extern sub_4e08f0:near
extern unk_b610e8:byte
extern unk_b6b988:byte
extern unk_ba680d:byte
extern unk_c17054:byte
extern userTracksStuff:byte
public _ZN16CAEAudioHardware10InitialiseEv
public loc_4d996f
public loc_4d9971
public loc_4d99a1
public loc_4d99a3
public loc_4d99cb
public loc_4d99df
public loc_4d99fa
public loc_4d9a0f
public loc_4d9a8c
public loc_4d9a8e
public loc_4d9ab4
public loc_4d9ace
public loc_4d9ae3
public loc_4d9b00
public loc_4d9b38
public loc_4d9b3a
public loc_4d9b55
public loc_4d9b90
public loc_4d9ba5
public loc_4d9bb0
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware10InitialiseEv:
push -1
push offset _eh_handler_4d9930
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 06E4h
mov esi, ecx
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 0Ch], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 018h], ebx
je short loc_4d996f
mov ecx, eax
call near ptr dummy_4DFB10
jmp short loc_4d9971
loc_4d996f:
xor eax, eax
loc_4d9971:
or edi, 0FFFFFFFFh
push 01Ch
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esi + 0D98h], eax
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 0Ch], eax
cmp eax, ebx
mov dword ptr [esp + 018h], 1
je short loc_4d99a1
mov ecx, eax
call near ptr _ZN14CAETrackLoaderC2Ev
jmp short loc_4d99a3
loc_4d99a1:
xor eax, eax
loc_4d99a3:
mov ecx, dword ptr [esi + 0D98h]
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 0D9Ch], eax
call near ptr sub_4e08f0
test al, al
je short loc_4d99cb
mov ecx, dword ptr [esi + 0D9Ch]
call near ptr _ZN14CAETrackLoader10InitialiseEv
test al, al
jne short loc_4d99df
loc_4d99cb:
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4d99df:
push ebp
push ebx
call dword ptr ds:[__imp__CoInitialize@4]
push ebx
lea ebp, [esi + 0DA0h]
push ebp
push ebx
call dword ptr ds:[__imp__EAXDirectSoundCreate8@12]
test eax, eax
jge short loc_4d9a0f
loc_4d99fa:
pop ebp
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4d9a0f:
mov ecx, dword ptr [ebp]
lea eax, [esi + 0DACh]
push eax
mov dword ptr [eax], 060h
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx + 010h]
mov edx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [edx]
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax]
push 2
push edx
push eax
call dword ptr [ecx + 018h]
cmp eax, ebx
jl short loc_4d99fa
push 010h
push 0BB80h
push 2
mov ecx, esi
call near ptr sub_4d9640
test al, al
je short loc_4d99fa
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax]
lea edx, [esi + 0DA4h]
push edx
push eax
call dword ptr [ecx + 020h]
push 060098h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 2
je short loc_4d9a8c
mov ecx, dword ptr [ebp]
push ebx
push ecx
mov ecx, eax
call near ptr _ZN19CAEStreamingChannelC2Et
jmp short loc_4d9a8e
loc_4d9a8c:
xor eax, eax
loc_4d9a8e:
mov ecx, eax
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esi + 0E10h], eax
call near ptr _ZN19CAEStreamingChannel10InitialiseEv
mov eax, dword ptr [esi + 0DE4h]
cmp eax, 018h
jb short loc_4d9ace
cmp eax, 040h
jb short loc_4d9ab4
mov eax, 040h
loc_4d9ab4:
add eax, -7
mov word ptr [esi + 08Eh], ax
mov byte ptr [esi + 4], 1
mov dword ptr ds:[unk_b610e8], 7
jmp short loc_4d9ae3
loc_4d9ace:
mov eax, 030h
mov word ptr [esi + 08Eh], ax
mov byte ptr [esi + 4], 0
mov dword ptr ds:[unk_b610e8], eax
loc_4d9ae3:
mov edi, 1
cmp word ptr [esi + 08Eh], di
jbe short loc_4d9b55
lea ebx, [esi + 0E68h]
jmp short loc_4d9b00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4d9b00:
push 090h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_4d9b38
mov ecx, dword ptr [ebp]
xor edx, edx
mov dl, byte ptr [esi + 4]
push 010h
push 0AC44h
push edx
push edi
push ecx
mov ecx, eax
call near ptr _ZN16CAEStaticChannelC2Etjt
jmp short loc_4d9b3a
loc_4d9b38:
xor eax, eax
loc_4d9b3a:
mov dword ptr [ebx], eax
movzx edx, word ptr [esi + 08Eh]
inc edi
add ebx, 4
cmp edi, edx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
jl short loc_4d9b00
xor ebx, ebx
loc_4d9b55:
mov ecx, dword ptr [esi + 0E10h]
push 0C2C80000h
mov dword ptr [esi + 0E64h], ecx
call near ptr _ZN15CAEAudioChannel9SetVolumeEf
mov word ptr [esi + 6], 037h
mov al, byte ptr ds:[unk_ba680d]
test al, al
je short loc_4d9bb0
mov ecx, offset userTracksStuff
call near ptr _startUtraxThread
mov edi, dword ptr ds:[__imp__Sleep@4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4d9b90:
mov eax, dword ptr ds:[unk_b6b988]
cmp eax, 2
jl short loc_4d9ba5
cmp eax, 3
jg short loc_4d9ba5
mov dword ptr ds:[unk_b6b988], ebx
loc_4d9ba5:
cmp eax, 1
jne short loc_4d9bb0
push 064h
call edi
jmp short loc_4d9b90
loc_4d9bb0:
mov ecx, offset userTracksStuff
call near ptr InitializeUtrax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread10InitialiseEv
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread5StartEv
mov eax, dword ptr [esi + 0E10h]
lea edi, [esi + 0E14h]
push eax
mov ecx, edi
call near ptr _ZN15CAEStreamThread10InitialiseEP19CAEStreamingChannel
mov ecx, edi
call near ptr _ZN15CAEStreamThread5StartEv
mov cx, word ptr [esi + 08Eh]
pop ebp
mov word ptr [esi + 08Ch], cx
mov ecx, dword ptr [esp + 010h]
pop edi
mov byte ptr [esi], 1
pop esi
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
