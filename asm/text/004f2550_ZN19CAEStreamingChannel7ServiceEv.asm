.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel12UpdateStatusEv:near
extern _ZN15CAEAudioChannel20SetOriginalFrequencyEj:near
extern _ZN19CAEStreamingChannel10FillBufferEPvm:near
extern _ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab:near
extern _ZN19CAEStreamingChannel4StopEb:near
public _ZN19CAEStreamingChannel7ServiceEv
public loc_4f2581
public loc_4f25ae
public loc_4f25cc
public loc_4f25db
public loc_4f25f5
public loc_4f260c
public loc_4f262f
public loc_4f268f
public loc_4f2695
public loc_4f26d4
public loc_4f26e9
public loc_4f2720
public loc_4f2739
public loc_4f274c
public loc_4f2753
public loc_4f275b
public loc_4f2770
public loc_4f27bb
public loc_4f27e0
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel7ServiceEv:
sub esp, 010h
push ebx
push ebp
push esi
push edi
mov ebp, ecx
call near ptr _ZN15CAEAudioChannel12UpdateStatusEv
test byte ptr [ebp + 05Ch], 1
mov esi, 0FFFFFFFDh
mov ebx, 0FFFFFFFAh
je short loc_4f25cc
mov eax, dword ptr [ebp + 060074h]
cmp eax, -1
jne short loc_4f2581
mov dword ptr [ebp + 060074h], esi
jmp short loc_4f25db
loc_4f2581:
cmp eax, esi
je short loc_4f25db
cmp eax, -4
je short loc_4f25db
cmp eax, -5
jne short loc_4f25ae
mov ecx, dword ptr [ebp + 060084h]
inc ecx
mov eax, ecx
cmp eax, 6
mov dword ptr [ebp + 060084h], ecx
jle short loc_4f25db
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
jmp short loc_4f25db
loc_4f25ae:
cmp eax, -2
mov dword ptr [ebp + 060084h], 0
je short loc_4f25db
cmp eax, ebx
jne short loc_4f25db
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 048h]
jmp short loc_4f25db
loc_4f25cc:
cmp dword ptr [ebp + 060074h], -5
jne short loc_4f25db
mov dword ptr [ebp + 060074h], ebx
loc_4f25db:
cmp dword ptr [ebp + 060074h], esi
mov edi, 0FFFFFFF9h
jne short loc_4f25f5
mov eax, dword ptr [ebp + 05Ch]
test eax, eax
jne short loc_4f25f5
mov dword ptr [ebp + 060074h], edi
loc_4f25f5:
mov eax, dword ptr [ebp + 060074h]
cmp eax, esi
je short loc_4f260c
cmp eax, -4
je short loc_4f260c
cmp eax, edi
jne near ptr loc_4f2753
loc_4f260c:
mov ecx, dword ptr [ebp + 06006Ch]
mov eax, dword ptr [ecx]
call dword ptr [eax + 014h]
cmp eax, dword ptr [ebp + 040h]
je short loc_4f262f
mov ecx, dword ptr [ebp + 06006Ch]
mov edx, dword ptr [ecx]
call dword ptr [edx + 014h]
push eax
mov ecx, ebp
call near ptr _ZN15CAEAudioChannel20SetOriginalFrequencyEj
loc_4f262f:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push 0
lea edx, [esp + 020h]
push edx
push eax
call dword ptr [ecx + 010h]
mov eax, 0AAAAAAABh
mul dword ptr [esp + 01Ch]
mov al, byte ptr [ebp + 066h]
shr edx, 012h
db 03Ah,0D0h ; cmp dl, al
mov byte ptr [esp + 013h], dl
je near ptr loc_4f2753
mov ecx, dword ptr [ebp + 060074h]
mov eax, 0FFFFFFFCh
cmp ecx, eax
jne near ptr loc_4f275b
mov al, byte ptr [ebp + 045h]
test al, al
je short loc_4f268f
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
pop edi
pop esi
mov dword ptr [ebp + 060074h], ebx
mov byte ptr [ebp + 045h], 0
pop ebp
pop ebx
add esp, 010h
ret
loc_4f268f:
xor ebx, ebx
mov byte ptr [ebp + 045h], 1
loc_4f2695:
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [eax]
push 0
push 0
push 0
lea ecx, [esp + 024h]
push ecx
lea ecx, [esp + 024h]
push ecx
movzx ecx, byte ptr [ebp + 066h]
lea ecx, [ecx + ecx*2]
push 060000h
shl ecx, 011h
push ecx
push eax
call dword ptr [edx + 02Ch]
test eax, eax
jl near ptr loc_4f274c
test ebx, ebx
jbe short loc_4f26e9
mov ecx, dword ptr [esp + 018h]
cmp ebx, ecx
jae short loc_4f26d4
mov ecx, ebx
loc_4f26d4:
mov esi, dword ptr [ebp + 068h]
mov edi, dword ptr [esp + 014h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_4f26e9:
mov edx, dword ptr [esp + 014h]
mov ecx, 060000h
sub ecx, ebx
lea edi, [edx + ebx*1]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [esp + 018h]
xor eax, eax
test ecx, 0FFFFFFFCh
jbe short loc_4f2739
jmp short loc_4f2720
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_4f2720:
mov ecx, dword ptr [esp + 014h]
or dword ptr [ecx + eax*4], 010001h
mov ecx, dword ptr [esp + 018h]
mov edx, ecx
inc eax
shr edx, 2
cmp eax, edx
jb short loc_4f2720
loc_4f2739:
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [eax]
push 0
push 0
push ecx
mov ecx, dword ptr [esp + 020h]
push ecx
push eax
call dword ptr [edx + 04Ch]
loc_4f274c:
mov dl, byte ptr [esp + 013h]
mov byte ptr [ebp + 066h], dl
loc_4f2753:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_4f275b:
mov cl, byte ptr [ebp + 063h]
test cl, cl
je short loc_4f2770
xor ebx, ebx
mov byte ptr [ebp + 063h], bl
mov byte ptr [ebp + 062h], 1
jmp near ptr loc_4f2695
loc_4f2770:
mov cl, byte ptr [ebp + 062h]
test cl, cl
je short loc_4f27bb
mov esi, dword ptr [ebp + 060070h]
push 0
mov ecx, ebp
mov dword ptr [ebp + 060070h], 0
mov dword ptr [ebp + 060074h], edi
call near ptr _ZN19CAEStreamingChannel4StopEb
push 0
push 0
push esi
mov ecx, ebp
call near ptr _ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab
mov edx, dword ptr [ebp]
push 03F800000h
push 0
push 0
mov ecx, ebp
call dword ptr [edx + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_4f27bb:
mov cl, byte ptr [ebp + 064h]
test cl, cl
jne short loc_4f27e0
mov eax, dword ptr [ebp + 068h]
push 060000h
push eax
mov ecx, ebp
call near ptr _ZN19CAEStreamingChannel10FillBufferEPvm
mov cl, byte ptr [esp + 013h]
mov ebx, eax
mov byte ptr [ebp + 067h], cl
jmp near ptr loc_4f2695
loc_4f27e0:
pop edi
pop esi
mov dword ptr [ebp + 060074h], eax
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h
.text ends
end
