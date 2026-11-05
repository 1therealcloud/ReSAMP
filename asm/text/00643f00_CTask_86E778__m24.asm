.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6408d0:near
extern sub_6d1bd0:near
public CTask_86E778__m24
public loc_643f40
public loc_643f60
public loc_643f76
.text segment byte public use32 'CODE'
CTask_86E778__m24:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov esi, ecx
je short loc_643f40
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_643f40
mov ecx, dword ptr [esi + 0Ch]
cmp eax, ecx
jne short loc_643f40
push edi
call near ptr sub_6d1bd0
test al, al
je short loc_643f40
push edi
push 02CFh
mov ecx, esi
call near ptr sub_6408d0
pop edi
pop esi
ret 4
loc_643f40:
mov eax, dword ptr [esi + 010h]
test eax, eax
mov eax, dword ptr [esi + 0Ch]
jne short loc_643f60
test eax, eax
je short loc_643f76
push edi
push 02C8h
mov ecx, esi
call near ptr sub_6408d0
pop edi
pop esi
ret 4
loc_643f60:
test eax, eax
je short loc_643f76
push edi
push 0387h
mov ecx, esi
call near ptr sub_6408d0
pop edi
pop esi
ret 4
loc_643f76:
push edi
push 0516h
mov ecx, esi
call near ptr sub_6408d0
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
