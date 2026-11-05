.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fclose:near
extern _fopen:near
extern _fread:near
public _ZN8CFileMgr8LoadFileEPKcPhiS1_
public loc_5388ae
public loc_5388b6
public loc_5388ea
.text segment byte public use32 'CODE'
_ZN8CFileMgr8LoadFileEPKcPhiS1_:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 4]
push edi
push eax
push ecx
call near ptr _fopen
mov edi, eax
add esp, 8
test edi, edi
jne short loc_5388ae
or eax, 0FFFFFFFFh
pop edi
ret
loc_5388ae:
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
xor esi, esi
loc_5388b6:
push edi
push 04000h
lea edx, [esi + ebx*1]
push 1
push edx
call near ptr _fread
add esp, 010h
test eax, eax
jl short loc_5388ea
add esi, eax
cmp eax, 04000h
je short loc_5388b6
push edi
mov byte ptr [esi + ebx*1], 0
call near ptr _fclose
add esp, 4
mov eax, esi
pop esi
pop ebx
pop edi
ret
loc_5388ea:
pop esi
pop ebx
or eax, 0FFFFFFFFh
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
