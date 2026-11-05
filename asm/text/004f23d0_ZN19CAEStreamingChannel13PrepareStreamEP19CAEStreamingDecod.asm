.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN15CAEAudioChannel20SetOriginalFrequencyEj:near
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern _ZN19CAEStreamingChannel10FillBufferEPvm:near
public _ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab
public loc_4f2409
public loc_4f242a
public loc_4f2434
public loc_4f244b
public loc_4f24b4
public loc_4f24b7
public loc_4f24c1
public loc_4f24da
public loc_4f24eb
public loc_4f250a
public loc_4f253b
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor ebx, ebx
cmp edi, ebx
mov esi, ecx
je near ptr loc_4f253b
mov ecx, dword ptr [esi + 8]
cmp ecx, ebx
je near ptr loc_4f253b
cmp byte ptr [esp + 018h], bl
je short loc_4f2434
mov eax, dword ptr [esi + 060074h]
cmp eax, -3
je short loc_4f2409
cmp eax, -4
je short loc_4f2409
cmp eax, -1
jne short loc_4f242a
loc_4f2409:
push 1
push 023h
push 0C2C80000h
push ecx
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f242a
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4f242a:
mov dword ptr [esi + 060074h], 0FFFFFFFAh
loc_4f2434:
mov ecx, dword ptr [esi + 06006Ch]
cmp ecx, ebx
je short loc_4f244b
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx + 018h]
mov dword ptr [esi + 06006Ch], ebx
loc_4f244b:
mov al, byte ptr [esp + 014h]
push 2
push ebx
push ebx
lea edx, [esp + 024h]
push edx
lea edx, [esp + 020h]
push edx
and al, 1
push ebx
mov byte ptr [esi + 061h], al
mov eax, dword ptr [esi + 8]
push ebx
mov dword ptr [esi + 06006Ch], edi
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 02Ch]
test eax, eax
jl short loc_4f24eb
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
mov ecx, esi
call near ptr _ZN19CAEStreamingChannel10FillBufferEPvm
mov ecx, dword ptr [esp + 018h]
mov edx, eax
cmp edx, ecx
je short loc_4f24b4
mov edi, dword ptr [esp + 010h]
sub ecx, edx
add edi, edx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [esp + 018h]
mov byte ptr [esi + 064h], 1
jmp short loc_4f24b7
loc_4f24b4:
mov byte ptr [esi + 064h], bl
loc_4f24b7:
xor eax, eax
test ecx, 0FFFFFFFCh
jbe short loc_4f24da
loc_4f24c1:
mov ecx, dword ptr [esp + 010h]
or dword ptr [ecx + eax*4], 010001h
mov ecx, dword ptr [esp + 018h]
mov edx, ecx
inc eax
shr edx, 2
cmp eax, edx
jb short loc_4f24c1
loc_4f24da:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
push ebx
push ebx
push ecx
mov ecx, dword ptr [esp + 01Ch]
push ecx
push eax
call dword ptr [edx + 04Ch]
loc_4f24eb:
mov eax, dword ptr [esi + 060074h]
cmp eax, -3
je short loc_4f250a
cmp eax, -1
je short loc_4f250a
cmp eax, -7
je short loc_4f250a
mov dword ptr [esi + 060074h], 0FFFFFFFEh
loc_4f250a:
mov ecx, dword ptr [esi + 06006Ch]
mov byte ptr [esi + 066h], bl
mov edx, dword ptr [ecx]
call dword ptr [edx + 014h]
push eax
mov ecx, esi
call near ptr _ZN15CAEAudioChannel20SetOriginalFrequencyEj
mov byte ptr [esi + 063h], bl
mov byte ptr [esi + 062h], bl
mov byte ptr [esi + 045h], bl
mov esi, dword ptr [esi + 8]
mov eax, dword ptr [esi]
push ebx
push esi
call dword ptr [eax + 034h]
pop edi
pop esi
xor eax, eax
pop ebx
ret 0Ch
loc_4f253b:
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
