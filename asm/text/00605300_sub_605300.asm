.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern sub_5fff90:near
extern unk_858b14:byte
extern unk_859a90:byte
public sub_605300
.text segment byte public use32 'CODE'
sub_605300:
push ecx
push ebx
xor ebx, ebx
push esi
mov esi, ecx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov byte ptr [esi + 0Ch], bl
mov byte ptr [esi + 0Dh], bl
lea ecx, [esi + 01Ch]
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
mov byte ptr [ecx], 1
mov dword ptr [ecx + 4], ebx
mov dword ptr [ecx + 8], ebx
mov byte ptr [ecx + 0Ch], bl
mov byte ptr [ecx + 0Dh], bl
push edi
mov dword ptr [ecx + 010h], ebx
mov dword ptr [ecx + 014h], ebx
call near ptr sub_5fff90
mov dword ptr [esi + 0ACh], ebx
mov dword ptr [esi + 0B0h], ebx
mov byte ptr [esi + 0B4h], bl
mov byte ptr [esi + 0B5h], bl
mov byte ptr [esi + 0B8h], 1
mov byte ptr [esi + 0B9h], bl
mov byte ptr [esi + 0BAh], bl
mov dword ptr [esi + 0BCh], ebx
mov dword ptr [esi + 0C0h], ebx
mov byte ptr [esi + 0C4h], bl
mov byte ptr [esi + 0C5h], bl
mov dword ptr [esi + 0C8h], ebx
mov dword ptr [esi + 0CCh], ebx
mov byte ptr [esi + 0D0h], bl
mov byte ptr [esi + 0D1h], bl
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859a90]
call near ptr __ftol2
sub edi, eax
mov dword ptr [esi], edi
pop edi
mov eax, esi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
