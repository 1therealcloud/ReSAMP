.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z26RwTexDictionaryStreamWritePK15RwTexDictionaryP8RwStream:near
public _ZN11CFileLoader17SaveTexDictionaryEP15RwTexDictionaryPKc
public loc_5b38ee
.text segment byte public use32 'CODE'
_ZN11CFileLoader17SaveTexDictionaryEP15RwTexDictionaryPKc:
mov eax, dword ptr [esp + 8]
push esi
push eax
push 2
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_5b38ee
mov ecx, dword ptr [esp + 8]
push esi
push ecx
call near ptr _Z26RwTexDictionaryStreamWritePK15RwTexDictionaryP8RwStream
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 010h
loc_5b38ee:
pop esi
ret
.text ends
end
