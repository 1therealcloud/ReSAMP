.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z26CameraObscuredByWaterLevelv:near
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera20TryToStartNewCamModeEi:near
extern aCincam:byte
extern gbCineyCamMessageDisplayed:byte
extern sub_51d770:near
extern unk_8cc471:byte
extern unk_8cc894:byte
extern unk_8ccef8:byte
extern unk_b6ec2d:byte
extern unk_b6ec34:byte
extern unk_b7012c:byte
public _ZN7CCamera28ProcessObbeCinemaCameraPlaneEv
public loc_526cea
public loc_526d16
public loc_526d3c
public loc_526d43
public loc_526d49
public loc_526d60
public loc_526d8b
public loc_526d92
public loc_526d98
public loc_526db1
public loc_526de5
public loc_526dea
public loc_526dfa
.text segment byte public use32 'CODE'
_ZN7CCamera28ProcessObbeCinemaCameraPlaneEv:
mov al, byte ptr ds:[unk_b6ec2d]
push ebx
push esi
push edi
xor edi, edi
test al, al
mov esi, ecx
mov ebx, 1
jne short loc_526cea
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
test al, al
mov dword ptr ds:[unk_8ccef8], 0FFFFFFFFh
mov byte ptr ds:[unk_b6ec34], bl
jle short loc_526d16
mov al, byte ptr [esi + 0CF0h]
test al, al
jne short loc_526d16
mov cl, byte ptr ds:[gbCineyCamMessageDisplayed]
push edi
push edi
dec cl
push ebx
mov byte ptr ds:[gbCineyCamMessageDisplayed], cl
push offset aCincam
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
mov al, byte ptr ds:[unk_b6ec2d]
add esp, 010h
test al, al
je short loc_526d16
loc_526cea:
call near ptr _Z26CameraObscuredByWaterLevelv
test al, al
jne short loc_526d16
mov ecx, dword ptr ds:[unk_8ccef8]
mov eax, dword ptr ds:[unk_b7012c]
mov edx, dword ptr [ecx*4 + unk_8cc894]
push eax
push edx
mov ecx, esi
call near ptr sub_51d770
test al, al
je near ptr loc_526de5
loc_526d16:
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccef8]
cdq
mov ecx, 6
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccef8], edx
jge short loc_526d3c
mov edx, 5
jmp short loc_526d43
loc_526d3c:
cmp edx, 5
jle short loc_526d49
xor edx, edx
loc_526d43:
mov dword ptr ds:[unk_8ccef8], edx
loc_526d49:
mov edx, dword ptr [edx*4 + unk_8cc894]
push edx
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
jne near ptr loc_526dfa
loc_526d60:
cmp edi, 6
jg short loc_526db1
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccef8]
cdq
mov ecx, 6
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccef8], edx
jge short loc_526d8b
mov edx, 5
jmp short loc_526d92
loc_526d8b:
cmp edx, 5
jle short loc_526d98
xor edx, edx
loc_526d92:
mov dword ptr ds:[unk_8ccef8], edx
loc_526d98:
mov edx, dword ptr [edx*4 + unk_8cc894]
push edx
mov ecx, esi
inc edi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
je short loc_526d60
cmp edi, 6
jl short loc_526dfa
loc_526db1:
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
cmp word ptr [ecx + esi*1 + 0180h], 012h
mov eax, 6
mov dword ptr ds:[unk_8ccef8], eax
je short loc_526dea
push 01Dh
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b7012c], edx
loc_526de5:
mov eax, dword ptr ds:[unk_8ccef8]
loc_526dea:
pop edi
mov dword ptr [esi + 0C34h], eax
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_526dfa:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[unk_8ccef8]
pop edi
mov dword ptr [esi + 0C34h], edx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
mov dword ptr ds:[unk_b7012c], ecx
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
