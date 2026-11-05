.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
public sub_4da2c0
public loc_4da2e0
public loc_4da2fb
public loc_4da314
.text segment byte public use32 'CODE'
sub_4da2c0:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 010h], eax
lea esi, [edi + 0208h]
mov ebp, 012Ch
xor ebx, ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4da2e0:
cmp byte ptr [esi + 010h], 2
jne short loc_4da314
mov ecx, dword ptr [esp + 010h]
cmp ecx, dword ptr [esi + 0Ch]
jb short loc_4da314
mov ecx, dword ptr [esi + 8]
cmp ecx, ebx
je short loc_4da2fb
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4da2fb:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov byte ptr [esi + 011h], 0C3h
mov byte ptr [esi + 012h], 0C3h
mov dword ptr [esi + 8], ebx
mov byte ptr [esi + 010h], bl
dec dword ptr [edi + 0204h]
loc_4da314:
add esi, 014h
dec ebp
jne short loc_4da2e0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end
