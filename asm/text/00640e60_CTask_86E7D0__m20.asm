.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63b6c0:near
public CTask_86E7D0__m20
public loc_640e8e
public loc_640ea9
public loc_640eb8
public loc_640ec9
.text segment byte public use32 'CODE'
CTask_86E7D0__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 032Ch
je short loc_640eb8
sub eax, 012h
je short loc_640e8e
dec eax
jne short loc_640ec9
push 032Ch
mov ecx, esi
call near ptr sub_63b6c0
pop edi
pop esi
ret 4
loc_640e8e:
mov ecx, dword ptr [esi + 8]
mov al, byte ptr [ecx + 01Ch]
test al, al
mov ecx, esi
jne short loc_640ea9
push 0516h
call near ptr sub_63b6c0
pop edi
pop esi
ret 4
loc_640ea9:
push 033Fh
call near ptr sub_63b6c0
pop edi
pop esi
ret 4
loc_640eb8:
push 0516h
mov ecx, esi
call near ptr sub_63b6c0
pop edi
pop esi
ret 4
loc_640ec9:
mov eax, edi
pop edi
pop esi
ret 4
.text ends
end
