.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr8ReadLineEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CDecision4FromERKS_:near
extern aDDDFFFFDDFFFFF:byte
extern aDataDecisionAl:byte
extern aR:byte
extern gta_empty_string:byte
extern sscanf:near
extern sub_600570:near
public _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
public loc_6076f0
public loc_607730
public loc_6079d2
public loc_607a4f
.text segment byte public use32 'CODE'
_ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker:
sub esp, 037Ch
push ebx
push offset aDataDecisionAl
call near ptr _ZN8CFileMgr6SetDirEPKc
mov eax, dword ptr [esp + 0388h]
push offset aR
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push offset gta_empty_string
mov ebx, eax
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 010h
test ebx, ebx
jg short loc_6076f0
xor al, al
pop ebx
add esp, 037Ch
ret
loc_6076f0:
push 0200h
lea ecx, [esp + 0184h]
push ecx
push ebx
call near ptr _ZN8CFileMgr8ReadLineEiPci
push 0200h
lea edx, [esp + 0190h]
push edx
push ebx
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 018h
test al, al
je near ptr loc_607a4f
push ebp
mov ebp, dword ptr [esp + 038Ch]
push esi
push edi
or edi, 0FFFFFFFFh
mov edi, edi
loc_607730:
lea eax, [esp + 0148h]
push eax
lea ecx, [esp + 0148h]
push ecx
lea edx, [esp + 0148h]
push edx
lea eax, [esp + 0148h]
push eax
lea ecx, [esp + 0148h]
push ecx
lea edx, [esp + 0148h]
push edx
lea eax, [esp + 06Ch]
push eax
lea ecx, [esp + 074h]
push ecx
lea edx, [esp + 0CCh]
push edx
lea eax, [esp + 0D4h]
push eax
lea ecx, [esp + 0E0h]
push ecx
lea edx, [esp + 0E0h]
push edx
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 0164h]
push ecx
lea edx, [esp + 0164h]
push edx
lea eax, [esp + 0164h]
push eax
lea ecx, [esp + 0164h]
push ecx
lea edx, [esp + 0164h]
push edx
lea eax, [esp + 0164h]
push eax
lea ecx, [esp + 098h]
push ecx
lea edx, [esp + 0A0h]
push edx
lea eax, [esp + 0F0h]
push eax
lea ecx, [esp + 0F8h]
push ecx
lea edx, [esp + 0104h]
push edx
lea eax, [esp + 0104h]
push eax
lea ecx, [esp + 088h]
push ecx
lea edx, [esp + 0180h]
push edx
lea eax, [esp + 0180h]
push eax
lea ecx, [esp + 0180h]
push ecx
lea edx, [esp + 0180h]
push edx
lea eax, [esp + 0180h]
push eax
lea ecx, [esp + 0180h]
push ecx
lea edx, [esp + 0C4h]
push edx
lea eax, [esp + 0CCh]
push eax
lea ecx, [esp + 0114h]
push ecx
lea edx, [esp + 011Ch]
push edx
lea eax, [esp + 0128h]
push eax
lea ecx, [esp + 0128h]
push ecx
lea edx, [esp + 0B8h]
push edx
lea eax, [esp + 019Ch]
push eax
lea ecx, [esp + 019Ch]
push ecx
lea edx, [esp + 019Ch]
push edx
lea eax, [esp + 019Ch]
push eax
lea ecx, [esp + 019Ch]
push ecx
lea edx, [esp + 019Ch]
push edx
lea eax, [esp + 0F0h]
push eax
lea ecx, [esp + 0F8h]
push ecx
lea edx, [esp + 0138h]
push edx
lea eax, [esp + 0140h]
push eax
lea ecx, [esp + 014Ch]
push ecx
lea edx, [esp + 014Ch]
push edx
lea eax, [esp + 0E8h]
push eax
lea ecx, [esp + 01B8h]
push ecx
lea edx, [esp + 01B8h]
push edx
lea eax, [esp + 01B8h]
push eax
lea ecx, [esp + 01B8h]
push ecx
lea edx, [esp + 01B8h]
push edx
lea eax, [esp + 01B8h]
push eax
lea ecx, [esp + 011Ch]
push ecx
lea edx, [esp + 0124h]
push edx
lea eax, [esp + 015Ch]
push eax
lea ecx, [esp + 0164h]
push ecx
lea edx, [esp + 0170h]
push edx
lea eax, [esp + 0170h]
push eax
lea ecx, [esp + 0118h]
push ecx
lea edx, [esp + 01D4h]
push edx
lea eax, [esp + 01D4h]
push eax
lea ecx, [esp + 01D4h]
push ecx
lea edx, [esp + 01D4h]
push edx
lea eax, [esp + 01D4h]
push eax
lea ecx, [esp + 01D4h]
push ecx
lea edx, [esp + 0148h]
push edx
lea eax, [esp + 0150h]
push eax
lea ecx, [esp + 0180h]
push ecx
lea edx, [esp + 0188h]
push edx
lea eax, [esp + 0194h]
push eax
lea ecx, [esp + 0194h]
push ecx
lea edx, [esp + 0148h]
push edx
lea eax, [esp + 0284h]
push eax
lea ecx, [esp + 014Ch]
push ecx
push offset aDDDFFFFDDFFFFF
lea edx, [esp + 02D0h]
push edx
call near ptr sscanf
add esp, 0148h
lea ecx, [esp + 0180h]
lea eax, [esp + 0168h]
mov edx, 6
loc_6079d2:
mov dword ptr [eax - 018h], edi
mov dword ptr [eax], 0
mov word ptr [ecx], 0
add eax, 4
add ecx, 2
dec edx
jne short loc_6079d2
lea eax, [esp + 0BCh]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 064h]
push edx
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 0160h]
call near ptr sub_600570
mov esi, dword ptr [esp + 010h]
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
lea ecx, [esp + 0150h]
push ecx
mov ecx, dword ptr [eax + esi*4 + 0C034h]
imul ecx, ecx, 03Ch
add ecx, ebp
call near ptr _ZN9CDecision4FromERKS_
push 0200h
lea edx, [esp + 0190h]
push edx
push ebx
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 0Ch
test al, al
jne near ptr loc_607730
pop edi
pop esi
pop ebp
loc_607a4f:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
mov al, 1
pop ebx
add esp, 037Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
