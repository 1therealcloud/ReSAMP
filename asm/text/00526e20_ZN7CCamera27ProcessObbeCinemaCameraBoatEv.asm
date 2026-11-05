.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera20TryToStartNewCamModeEi:near
extern aCincam:byte
extern gbCineyCamMessageDisplayed:byte
extern sub_51d770:near
extern unk_8cc471:byte
extern unk_8cc8b0:byte
extern unk_8ccefc:byte
extern unk_b6ec2d:byte
extern unk_b6ec34:byte
extern unk_b70130:byte
public _ZN7CCamera27ProcessObbeCinemaCameraBoatEv
public loc_526e79
public loc_526e88
public loc_526eab
public loc_526ed1
public loc_526ed8
public loc_526ede
public loc_526ef5
public loc_526f20
public loc_526f27
public loc_526f2d
public loc_526f46
public loc_526f7a
public loc_526f7f
public loc_526f8f
.text segment byte public use32 'CODE'
_ZN7CCamera27ProcessObbeCinemaCameraBoatEv:
mov al, byte ptr ds:[unk_b6ec2d]
push ebx
push esi
push edi
xor edi, edi
test al, al
mov esi, ecx
mov ebx, 1
jne short loc_526e88
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
test al, al
mov dword ptr ds:[unk_8ccefc], 0FFFFFFFFh
jle short loc_526e79
mov al, byte ptr [esi + 0CF0h]
test al, al
jne short loc_526e79
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
push edi
push edi
push ebx
dec al
push offset aCincam
mov ecx, offset TheText
mov byte ptr ds:[gbCineyCamMessageDisplayed], al
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
loc_526e79:
mov al, byte ptr ds:[unk_b6ec2d]
test al, al
mov byte ptr ds:[unk_b6ec34], bl
je short loc_526eab
loc_526e88:
mov ecx, dword ptr ds:[unk_8ccefc]
mov eax, dword ptr ds:[unk_b70130]
mov edx, dword ptr [ecx*4 + unk_8cc8b0]
push eax
push edx
mov ecx, esi
call near ptr sub_51d770
test al, al
je near ptr loc_526f7a
loc_526eab:
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccefc]
cdq
mov ecx, 3
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccefc], edx
jge short loc_526ed1
mov edx, 2
jmp short loc_526ed8
loc_526ed1:
cmp edx, 2
jle short loc_526ede
xor edx, edx
loc_526ed8:
mov dword ptr ds:[unk_8ccefc], edx
loc_526ede:
mov edx, dword ptr [edx*4 + unk_8cc8b0]
push edx
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
jne near ptr loc_526f8f
loc_526ef5:
cmp edi, 3
jg short loc_526f46
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccefc]
cdq
mov ecx, 3
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccefc], edx
jge short loc_526f20
mov edx, 2
jmp short loc_526f27
loc_526f20:
cmp edx, 2
jle short loc_526f2d
xor edx, edx
loc_526f27:
mov dword ptr ds:[unk_8ccefc], edx
loc_526f2d:
mov edx, dword ptr [edx*4 + unk_8cc8b0]
push edx
mov ecx, esi
inc edi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
je short loc_526ef5
cmp edi, 3
jl short loc_526f8f
loc_526f46:
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
cmp word ptr [ecx + esi*1 + 0180h], 012h
mov eax, 3
mov dword ptr ds:[unk_8ccefc], eax
je short loc_526f7f
push 01Dh
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b70130], edx
loc_526f7a:
mov eax, dword ptr ds:[unk_8ccefc]
loc_526f7f:
pop edi
mov dword ptr [esi + 0C34h], eax
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_526f8f:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[unk_8ccefc]
pop edi
mov dword ptr [esi + 0C34h], edx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
mov dword ptr ds:[unk_b70130], ecx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
