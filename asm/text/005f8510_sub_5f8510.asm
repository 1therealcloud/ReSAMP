.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f7540:near
public sub_5f8510
public loc_5f8535
public loc_5f8558
.text segment byte public use32 'CODE'
sub_5f8510:
mov al, byte ptr [esp + 8]
test al, al
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
je short loc_5f8535
mov ecx, dword ptr [esp + 014h]
push 0
push -1
lea eax, [esi + 0Ch]
push eax
push ecx
push edi
mov ecx, esi
call near ptr sub_5f7540
loc_5f8535:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_5f8558
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push 0
push edx
lea eax, [esi + 0ACh]
push eax
push ecx
push edi
mov ecx, esi
call near ptr sub_5f7540
loc_5f8558:
pop edi
pop esi
ret 018h
db 090h,090h,090h
.text ends
end
