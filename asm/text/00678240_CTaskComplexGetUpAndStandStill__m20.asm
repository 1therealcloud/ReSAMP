.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_678170:near
public CTaskComplexGetUpAndStandStill__m20
public loc_678275
public loc_678284
public loc_678295
.text segment byte public use32 'CODE'
CTaskComplexGetUpAndStandStill__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0CBh
je short loc_678284
sub eax, 2
jne short loc_678295
mov ecx, dword ptr [esi + 8]
mov al, byte ptr [ecx + 8]
test al, al
mov ecx, esi
je short loc_678275
push 0CBh
call near ptr sub_678170
pop edi
pop esi
ret 4
loc_678275:
push 0516h
call near ptr sub_678170
pop edi
pop esi
ret 4
loc_678284:
push 0516h
mov ecx, esi
call near ptr sub_678170
pop edi
pop esi
ret 4
loc_678295:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
